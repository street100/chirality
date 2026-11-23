---
row: lowering-and-emit/LE56
arc: lowering-and-emit
title: a user surface for checked lower-level blocks, the block grain of `records/author-calls.md:769`, whose first blocks are the hand-written functions in `lib/lowering/tal/sys.chiral`, `bytes.chiral` and `sys-linkage.chiral`, typed and checked on one route with a program's own
kind: primitive
origin: new
req: 4
status: audited
updated: 2026-11-22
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
every `lib/` count below stands at that `HEAD` (§7). ⚑ Re-measured at `c33b7022`, 2026-11-19, after `E338` added six functions: §8. ⚑ Re-measured at `a170c33b`, 2026-11-22, by the DESIGN re-audit after `E199`, `E339` and `E392` added seventeen functions and `E392` built `ti-rget` and `sw8`: §9. `E330` is unbuilt, so the paths still stand under `lib/lowering/tal/`. ⚑ Revisited 2026-11-22 at `79d4a83c` against `E410`'s SPEC run, which found a raw address held in memory and the floor porttypes `E383` installed beyond §5a's rules: §10, and the ⚑ marks in §2, §5a, §5b and §6.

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
  (`E319`). `:782`, the name. `:788`, ruled 2026-11-22: typed hand functions on the allocator, a refused one on slots with its name and reason gated (question 5).
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

- **Bank.** No bank holds the lower level as its concept, and `LE51` found a
  definition is its home (`docs/arcs/parts/lowering-and-emit-LE51.md:51-53`);
  `E330` writes `docs/definitions/lower.md`, which seats the block grain on
  this row (`docs/arcs/parts/lowering-and-emit-LE51.md:204-213`).
  [[banks/attack-position]] holds the positions a block takes: the crossing
  (Shard 7, swept 2026-11-08, `docs/banks/attack-position.md:224-263`), a
  program nobody trusted (Shard 8, `:142-173`), the index (Shard 6, `:131-134`)
  and the allocator (Shard 5, `:110-129`). §5b carries their tables.
  [[banks/erasure]] places erasure at `lib/lowering/tal/erase.chiral`.

### The hand code, by form

Counted 2026-11-18 by `grep -o '(<form> '` per file, comments included; the `sys.chiral` row re-counted at `a170c33b`, 2026-11-22 (§9).

| file | functions | instructions written | sys face | constructor literals | where linked |
|---|---|---|---|---|---|
| `sys.chiral` (3,707 L) | 129, listed in `sys-lib` (`:3657`) | 838 `ti-const`, 354 `ti-prim`, 532 `ti-call`, 97 `ti-bnew`, 16 `ti-bget`, 36 `ti-bput`, 22 `ti-blen`, 6 `ti-rget` | 55 `ti-sys`, 53 `ti-bptr` | 94 `ti-cona`, 194 `ti-tcase` | `link-lib` (`sys-linkage.chiral:111-112`), whole into every image |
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
- **The calls are closed but for one.** Every literal `ti-call` in the three files names one of the
  179 hand functions (the 532, 46 and 7 callees, 2026-11-22 at `a170c33b`) but one: `nb-env-open` calls `nb-start-sp`
  (`sys.chiral:2011`), a leaf the conformer writes (`x64/mach.chiral:590-599`, `E392`). No hand function calls lowered code.
- **Registers are reused.** `LE59`'s census: twelve of the 175 in `sys.chiral`
  and `bytes.chiral` redefine a register, 164 sites (`sys-lib` 9 functions, 74
  sites; `native-lib` 3, 90; `buf-lib` none,
  `docs/arcs/parts/lowering-and-emit-LE59.md:84-99`), and four of them would
  change a register's type (`nb-sys-winsz`, `nb-sys-tcgets`, `nb-sys-ptsno`,
  register 7 at `sys.chiral:530`, `:552`, `:787`; `nb-argv-fill`, register 12
  at `:1793`, `:1796`). `LE59` closed on its DESIGN audit: the checker's walk
  is sound under redefinition and nothing reads one type per register
  (`docs/arcs/lowering-and-emit-arc.md:700`).
- **A raw address is passed as a cell.** The arena routines read and write a
  raw 8-byte slot by handing it to `nb-get-u64` and `nb-put-u64` with offset
  `-8`, so the cell routine's payload skip lands on the slot
  (`sys.chiral:155-158`, `:179-182`). The pool does the same with an `mmap`
  base: "the raw mmap region at `base` is addressed by passing `base - 8` as
  the cell" (`:1636-1637`), at `nb-pool-write` (`:1724`), `nb-pool-read`
  (`:1736`, `(op-sub) 4 12`) and `nb-pool-close` (`:1768`), which hands it to
  `nb-pool-zero` as a cell (`:1738-1739`, `:1770`). An integer becomes a cell
  pointer at five functions: `nb-arena-commit`, `nb-arena-grow`,
  `nb-pool-write`, `nb-pool-read`, `nb-pool-close`.
  ⚑ 2026-11-22 (§10): two of them also hold a raw address in memory and read
  it back. `nb-pool-create` tests `mmap`'s base against 0 and stores it into
  the `[base|size]` byte cell (`sys.chiral:1677`, `:1685`), which
  `nb-pool-write`, `nb-pool-read` and `nb-pool-close` reload as an integer
  (`:1704`, `:1736`, `:1764`); `nb-arena-commit` publishes the committed end,
  an address, into the arena's raw slot (`:159`), which `nb-arena-grow`
  reloads and rounds up to a page by `band` (`:183`, `:194`).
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
| an effectful crossing routed to a wrapper | 54 rows to 50 targets, 49 of them hand functions and one, `nb-heap-allocated` (`crossing-wraps.chiral:70`), a label the conformer writes itself (`x64/mach.chiral:572-588`), with no hand function behind it | `crossing-wraps.chiral:22-` | as above; the entry `cw-entry-fn` forwards `k` registers with no type (`sys-linkage.chiral:104-106`) |
| a call between hand code and the conformer's own bytes | `nb-arena-grow` alone called from inside the encodings (`x64/mach.chiral:566`); `nb-start-sp`, a conformer leaf, called from hand code alone (`nb-env-open`, `sys.chiral:2011`) | `x64/mach.chiral:552-566`, `:590-599` | by fixed bytes at `conv-own`'s positions (`docs/arcs/parts/lowering-and-emit-LE54.md:396`) |
| a program's own block | none: a program cannot hand lower-level code to the compiler | | |

The wrappers return what their crossing returned where the upper name's type
says otherwise: `wrap-put` returns the byte count and "the seam discards it
and yields the declared Unit" (`sys-linkage.chiral:27-28`).

⚑ 2026-11-22 (§10): 41 of the 92 rows, to 34 blocks, bind an upper name whose
type holds a constructor-less carrier, a porttype `E383` carries as
`nt-data X nil` (`compile-front.chiral:59-60`, `:77`) or an empty data such as
`Buf` (`lib/memory/buf.chiral:34-38`): 19 prim rows and 22 crossing rows. Two
blocks sit under rows of different carrier types: `nb-id` under six of its
eight (`I64 => Fd`, `Str => Backend`, `be-base`'s `Backend -> Str` and the
three seal exits), and `nb-sys-close` under `close`, `sock-close`,
`lsock-close` and `fd-close` (`crossing-wraps.chiral:30`, `:55-57`).

### What judges hand code today

Five structural judges run on every compile over the erased image and none
reads a type (`docs/arcs/parts/lowering-and-emit-LE51.md:98-111`): `E204`'s
`pure-lib-offender` (`compile-emit.chiral:455`), `E76`'s `ck-tiprog` keyed by
the function's name, default-deny by absence (`:458`, `sys-check.chiral:24-38`),
H8's `manifest-offender` (`:461`), `first-dup-go` (`:464`) and `E263`'s
`arity-offender` (`:467`). The typed checker `ck-fn` (`check.chiral:346`) is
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

- **Hand code never reaches the allocator today.** Ratified 2026-08-02: "Hand-tal
  (`nb-*`) reuses scratch registers and is exempt ... rd-packed applies to
  lowered functions only; the hand library keeps its truthful-slot emission"
  (`docs/implementation/rd-packed-cert.md:40-43`), an exemption that lapses for typed hand functions by `records/author-calls.md:788` (ruled 2026-11-22, question 5). `E301`'s emit mode builds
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

Measured at `a170c33b`, 2026-11-22, on shredtower through `tools/contain/remote.sh -m 2048 -t 600`:
`prog/samples/e126_socketpair_drain.prog`, a socket program, resolves to a
738-line, 35,407 B blob; `bin/chirality compile`, resolve included, takes 41 to 44 ms at a 21 MB peak,
to an 86,420 B ELF that carries `native-lib` and `link-lib` whole.
`sys.chiral` and `bytes.chiral` are 4,711 lines and 221,325 B of source.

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
2. **179 functions and one entry generator are untyped**, with literal tags,
   twelve register reuses, five functions laundering an integer into a cell,
   and one path terminated by the caller.
3. **Nothing checks the join.** 38 prim rows, 53 crossing rows and one encoder
   call bind an upper name to a routine whose register shape no judge
   compares with the name's type; at least one wrapper returns another type
   than its name declares.
4. **A program has no route.** No form, no admission rule, no altitude
   reading, no way for a program's block to reach the image.
5. **No block names a register.** `LE54`'s question 7 waits here.
6. **Hand code sits off the allocator** by origin, a ratified sub-call
   (`rd-packed-cert.md:40-43`) whose stated ground, register reuse, question 6
   removes; `records/author-calls.md:788` lifts it for typed hand functions (question 5).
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
  (`mach/slot-width.chiral:7-10`, `sw8` among them since `E392`, for `i-sget`, `i-sput`, `i-rget` and `i-rput`), of `E346`'s `Bx` (`bx-open`, `bx-proved`) and of `refine.chiral`'s `Constraint` and `SymOp` (`constraint`, `s-ge`, `s-gt`, `s-le`, `s-lt`, `s-ne`, `refine.chiral:10-17`) for `E346`'s `tt-rng` seats (`E369 SPEC:83`), and of `E334`'s
  `Conv` and `CLoc` (`LE54.md:296-301`, for `BConv`)), which the front half reads off the def's term
  into a `TFn` value: no variable, call, `let`, `lam` or reference to another
  def, so the block is its text. The def still type-checks as an ordinary upper
  def. Every hand def in `sys.chiral` and `bytes.chiral` is already such a tree
  at type `TIFn` (`grep -c '(let \|(lam '` reads 0 in `sys.chiral`; the 18 in
  `bytes.chiral` sit in six upper helpers at `:575-631`, none at `TIFn`). The
  audit's walk over all 156 bodies, §8's over 162 and the re-audit's over 179 (§9), found no atom but integers, strings and
  constructors (`cons`, `nil`, `pair`, `none`, `true`, `false`, `op-*`,
  `sw8`, `sw16`, `sw64` and the `ti-` and `t-` forms).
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
- **Costs:** about 4,711 lines of source, more once typed, added to every
  blob, against e126's 738 lines at 41 to 44 ms (§2).
- **Forbids:** nothing; a library edit reaches every program at its next
  compile.

#### Shape D2: as checked data inside the compiler
- **Form:** the library stays three constants of the compiler, now lists of
  `LowerBlock`. They are checked where the compiler is built: the compiler's
  own closure holds the library modules, so its self-compile admits each block
  through the program route, every rule of §5a included. At a program's
  compile the constants are erased and appended as today.
- **Costs:** an erase of 179 small functions per compile, about 6 ms by
  scaling the 70 ms the second erase of 1,990 functions costs
  (`docs/arcs/lowering-and-emit-arc.md` G7, `compile-back.chiral:184-193`).
  A program whose closure holds a library module pays admission of that
  module's blocks besides: fifteen importers outside `lib/lowering/` today,
  fourteen of `bytes.chiral` for its six upper helpers (`lib/protocol/term.chiral`,
  `grid.chiral`, `lib/runtime/poll.chiral`, `prog/scriba/command-loop.chiral`,
  six samples under `prog/samples/`, four under `tools/test/samples/`) and `lib/module/sig-derive.chiral` of `sys-linkage.chiral`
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
| 2 | How the library reaches an image | RESOLVED: Shape D2 | above; at any compile whose closure holds a library module, the self-compile and the fifteen importers of §4 alike, each block from the closure is admitted and takes its label, and the appended copy of that label is skipped, so `first-dup-go` (`compile-emit.chiral:464`) sees one; at the self-compile the compiler's library code and its data constants then both come from the new text and the build converges at `C1 == C2` once nothing else moves. Moving `bytes.chiral`'s six upper helpers (`:575-631`) and `SysBinding` out of the library modules, so those importers reach no block they do not call, is a SPEC step |
| 3 | What "registers named" means at the block grain | RESOLVED: every register declared and typed; the boundary named by the block's convention; fixed operands named by the record of the instruction that fixes them | `:769`'s block grain; Jasmin and regalloc2 name registers at boundaries and fixed operands, the body's registers virtual (§2, prior art); `LE54`'s Shape B forbids a register named in a signature (`docs/arcs/parts/lowering-and-emit-LE54.md:258-259`), so a block names one through a record the image table holds (§5a, B9) |
| 4 | A context switch, a kernel-side syscall entry | DEFERRED: the kernel-side syscall entry to `chirality-machine/CM15`; the user-level context switch to `lowering-and-emit/LE65`, owed row (3) of §6 | the roster row names both as placements this surface must express (`docs/arcs/lowering-and-emit-arc.md:697`). The syscall entry runs at ring 0, and `CM15` holds "a privilege field in the machine state, a class of privileged instructions" (`docs/arcs/chirality-machine-arc.md:237`), and owed row (4) widened it with a ⚑ naming the entry and the block convention its boundary declares. A context switch at ring 3 moves `rsp`, which is outside every record's universe (`LE54.md:312-315`, `E301`'s O7), needs no privilege, and no row held it until `LE65` (`docs/arcs/lowering-and-emit-arc.md:706`): `CM15` is privilege and `CM24` the raw instruction level (`:246`). `LE65`'s consumer is `records/author-calls.md:804`'s stackful scheduler task. Each is scheduled with its consumer (`docs/decisions/decision-primitive-with-consumer.md`) |
| 5 | Hand code on the allocator | RESOLVED: (a), `records/author-calls.md:788`, ruled 2026-11-22 | the author's ruling: once typed, the hand functions go on the register allocator like every lowered def, each one the checker refuses falling back to slots with its name and reason in a gated refusal; the 2026-08-02 exemption (`rd-packed-cert.md:40-43`) lapses for typed hand functions. Carried as: every block's erased `NFn` joins the label map `E301`'s emit mode builds, whose domain is today the lowered defs alone (`docs/elements/specs/E301-rd-packed-SPEC.md:67`); a block the allocator declines or `place-check` refuses emits under `rd-param`, `E301`'s slot fallback, with a `PlRef` naming the block, the walk index and the reason (`:280`, `:433-438`), returned beside the bytes (`:68`) and read by Phase 98's A2 (`:570-572`) and by this element's library row, which pins the library's refusals at zero and fails naming any block it meets (§6); a block holding a labelled register is never slotted, its refusal `pk-refuse` and a failed compile (`:438`), and a `bc-named` block refused fails by C6 (B9). Program blocks take the same discipline because the row is one route and one checker for both (`docs/arcs/lowering-and-emit-arc.md:697`), not by `:788`, whose subject is the hand functions. `rd-packed-cert.md:40-43` and `emitted-speed-X19.md:287`, `:539-542` describe the untyped library and hold until this element's last step, which amends both (§6, owed rows (5) and (6)) |
| 6 | Register reuse in the library | RESOLVED: all twelve functions rewritten single-assignment | `E301`'s allocator declines a def that is not (`emitted-speed-X19.md:539-542`), so under question 5's (a) any left reusing would sit on slots for convenience, which `:788` and `:776` both refuse. The row's ⚑ names four, from `LE59`'s Shape B, which closed; the checker forces none of the twelve (`docs/arcs/lowering-and-emit-arc.md:700`) and the allocator forces all twelve, 164 sites (re-measured by the audit, §7, at `c33b7022`, §8, and at `a170c33b`, §9, where none of the seventeen new functions reuses a register). Renumbered, no register changes type, so `LE59`'s four type changes vanish with them |
| 7 | Bounds of a block's byte access | RESOLVED: a block holding a byte access, a payload address, a raw address or a syscall is category B, and a `(cat A)` module holding one is refused | `docs/definitions/axis-typeability.md:21-24`: raw pointers and physical memory are B, "named, quarantined holes"; the checker proves types and no index is proven at the lower level. The rule extends `loader.chiral:284-303`'s crossing refusal. A proof of each index at the lower level, which would make such a block A, is owed as a roster row (§6) |
| 8 | Order against `E300` | RESOLVED: `E300` first; this element retires `ti-conn` and `ti-ncase` and keeps `hand-resolve`'s pin reader | PRB-190 is a live hole `E300` closes complete in itself; the typed `i-con` names its constructor (`ssa.chiral:31`) and erase resolves the tag from the declaration (`erase.chiral:50-56`), so once the library is typed the named erased forms have no producer. The library's constructors resolve against `E262`'s pins through `E300`'s `pin-decl` (`E300 SPEC:20-24`, `:27-31`), the declarations every program must match |
| 9 | Order against the other specced elements | RESOLVED: after `E330`, `E334`, `E262`, `E300` and `E346`'s steps 1 to 4; `E346`'s steps 5 and 6 after this element; either order with `E319`, `E393` and `E408`, whichever lands second typing the other's hand functions; step 6 after `E301` | `E330` moves every path; `E334` gives the kind B9 sets; `E346`'s steps 1 to 4 land on today's tree and give B4 the ties and facts its extents are proved by, while its steps 5 and 6 wait on this element (`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:148-157`); `E393` (SPEC audited) adds four hand functions and moves `nb-pool-zero` to `native-lib`, `E408` (designed) a crossing routine; one `lib`-touching build at a time. Blocks gain continuations when `E319` lands, being typed SSA |
| 10 | `ck-fn` on the shipping path | RESOLVED: for blocks, this element's call site, at admission; for lowered output, `enforcement/N8`'s | `LE51.md:196-203`. `check.chiral` joins the compiler's closure with whichever lands first; its eleven `tck-` names already admit it (`check.chiral:20-35`) |
| 11 | Secrets in a block | RESOLVED: by construction, question 5 being (a) | a block register's type carries the `tt-sec` label and its rung (`LE55` V1, `E336`; `emitted-speed-X19.md` §5 row 12); erasure puts it in the block's labelled set, and `LE55`'s V2 to V5 and V8 run in the same walk, with V4 reading each `i-sys` (`LE55.md:486`). A labelled argument into an unlabelled block parameter is `LE55`'s `rf-param`. A labelled block the allocator cannot place is a failed compile, never a slot (question 5). V3's refusal of a labelled argument into a hand, conformer or refused label (`LE55.md:306-308`) keeps holding for untyped hand code until the library's step, and for the conformer's leaves after it |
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
  address and stores the sum (`sys.chiral:1789-1792`).
  ⚑ 2026-11-22 (§10): `TalTy` also gains `(tt-kres (ok TalTy))`, the word a
  row of result kind `raw` returns, an `ok` value or an errno, related to
  itself alone like the other two; and the address arm adds `band` of a
  `tt-raw` and a `tt-i64` at `tt-raw`, which the arena's round-up to a page
  needs (`sys.chiral:194`). No `band` reaches a `tt-addr`. A `tt-raw` already
  takes any offset by `add`, so the arm forges nothing the first did not.
- `Instr` gains `(i-sys dst nr srcs)`, `(i-bptr dst src)`, `(i-rget dst rty w base
  off)` and `(i-rput w base off val)`, the last two a load and a store at a raw
  address plus `off` scaled by the width, as `ti-sget` scales its index, at `SlotW`'s widths, `sw8` among them (`slot-width.chiral:7-10`), with no length
  word skipped. `TInstr` gains `ti-rput`; `ti-sys`, `ti-bptr` and `ti-rget`
  exist (`ir.chiral:38-40`), `ti-rget` built by `E392` for its environment routines at this spelling. `ti-rput`'s encoder arm is `ti-sput`'s
  less the eight-byte skip, as `ti-rget`'s is `ti-sget`'s. Like `i-bnew`, `i-bget` and `i-blen`, three of the four
  carry no `ty`, and the form fixes each result: `i-bptr` is `tt-addr` and `i-sys` the row's result (B4). `i-rget`'s `rty` is `tt-i64`,
  or `tt-raw` at `sw64` from a `tt-raw` base, the one load that mints an address: a pointer the kernel wrote at the initial stack, which `nb-env-scan` reads
  (`sys.chiral:2033`, `E392`), held by B3's category B.
  ⚑ 2026-11-22 (§10): `i-rput`'s `val` is a `tt-i64` at any width, or a
  `tt-raw` at `sw64` into a `tt-raw` base, the store that load reads back. The
  arena publishes its committed end, an address, into its raw slot and reloads
  it (`sys.chiral:159`, `:183`). Raw memory holds no type per word, so a word
  stored as an integer reloads as an address; that is the hold the initial
  stack already rests on, B3's category B, and no new one.
- `BConv := (bc-own) | (bc-named (c Conv))`, the block's boundary, `Conv` being
  `E334`'s record (`LE54.md:296-301`), built by `conv-rec`, since `kernel.chiral`
  already holds `conv` (`E334-calling-convention-on-functions-type-SPEC.md:49`);
  the field is `bconv` for the same reason.
- ⚑ 2026-11-22 (§10), **the kernel's value-or-errno word.** `TalTerm` gains
  `(t-kres src okr ok errr err)`. `src` is a `tt-kres k`; the `ok` block runs
  with `okr` bound at `k`, and the `err` block with `errr` bound at `tt-i64`
  to the word as the kernel returned it. The split is the kernel's own: a
  result in `[-4095, -1]` is an errno, any other word a value (Linux's
  `MAX_ERRNO`, 4095 by `include/linux/err.h`, unpinned and owed in §10, which the eBPF verifier reads as the floor of a helper's
  error-or-size result, `LXBPFVERC:10196-10197`, pinned by FD-214). It erases
  to two compares and two `ti-tcase`s, the shape the probe built
  (§10). No other form reads a `tt-kres`; a block may return it or pass it
  unread, so a one-syscall helper hands `mmap`'s word to its caller as it
  came. The address `mmap` maps exists only inside `ok`, so a failed map
  never becomes an address.
- ⚑ 2026-11-22 (§10), **carriers at the floor.** `E383` lowers a porttype `X`
  to `nt-data X nil`, a nominal type with no constructor
  (`compile-front.chiral:59-60`, `:77`), and an empty data such as `Buf` was
  already `nt-data Buf args`. A block names either as that `tt-data`. What
  word stands behind it is stated once per carrier, beside `LowerBlock`:
  `(data CarRep () (cr-word (ty TalTy)) (cr-rec (ftys (List TalTy))))` and
  `(data LowerCarrier () (lower-carrier (name Str) (rep CarRep)))`. A def at
  `LowerCarrier` is a carrier row, read by Shape A's reader under B1. A
  representation's types are drawn from `tt-i64`, `tt-str`, `tt-bytes` and
  `tt-raw`, never `tt-word`, `tt-addr` or `tt-kres`. `Instr` gains
  `(i-mint dst ty srcs)`, which makes `dst` at `ty`, a `tt-data X targs`
  whose row types `srcs` (one source for `cr-word`, one per field for
  `cr-rec`), and `(i-peel dsts src)`, which binds `dsts` at the row's types
  from a `src` at `tt-data X targs`. A `cr-word` mint or peel erases to a copy,
  `en-prim dst (op-bor) src src`; a `cr-rec` mint erases to `n-cona dst 0
  srcs`, and its peel to a one-branch boxed case binding the fields over the
  rest of the block, the shape `nb-wait` takes today (`sys.chiral:3646`). A
  record has no store form, so a field reads back what it was minted with.
  The rows at `79d4a83c`: `Fd`, `Sock` and `LSock` at `cr-word tt-i64`, a
  descriptor; `Env` at `cr-word tt-raw`, the environment's address
  (`sys.chiral:2009-2019`); `Backend` at `cr-word tt-str` (`erase.chiral:167-169`);
  `Buf`, `Bbuf`, `Hbuf`, `Arr` and `Harr` at `cr-word tt-bytes`, the cell
  `buf-lib` allocates (`bytes.chiral:900-906`); and `Pool` at
  `cr-rec (tt-raw tt-i64)`, its base and its size, in place of the
  `[base|size]` byte cell. `Clock`, `Timer`, `Pty` and `Secret` take no row:
  no library block mints or peels them, and `nb-time-mono` and `nb-sleep-ms`
  hand back the cap they were given at its own type.

**Admission**, run on every block a compile meets, in this order, each refusal
naming the block and the rule:

| rule | checks | holds |
|---|---|---|
| B1 | the def's term is a closed literal tree (Shape A) | the block is its text |
| B2 | the module declares a coordinate at the lower altitude | altitude gains its consumer (`kernel.chiral:111`); a block in a module at another altitude, or with none, is refused |
| B3 | a block holding `i-sys`, `i-bptr`, `i-rget`, `i-rput` or a byte instruction sits in a `(cat B)` or `(cat C)` module. ⚑ 2026-11-22 (§10): so does a block holding `t-kres`, or an `i-mint` or `i-peel` of a carrier whose row holds `tt-raw`; a mint or peel at any other row may sit in `(cat A)` | question 7 |
| B4 | each `i-sys` meets its registry row: the block's label registered with that number (`E76`, now at admission as well as emit), and each argument of the row's kind. Kinds: `int`, a `tt-i64`; `raw`, a `tt-raw`; `path`, a `tt-addr` of the cell `nb-cstr` returns, which appends the terminator and refuses an interior zero byte; `cell e`, a `tt-addr` that is `i-bptr` of a cell `c`, or that plus an offset `o`, where `e` is the extent the kernel reads or writes from it, which the row states as a length argument (`write`, `read`, `getdents64`, `sendto`), a constant (a `timespec`'s 16 for `clock_gettime` and each of `nanosleep`'s, `wait4`'s 4, `pipe`'s and `socketpair`'s 8, a `msghdr`'s 56, and the struct size of each `ioctl` request, `fstat`, `fstatfs`, `rt_sigaction` and `openat2`) or a count argument times a stride (`poll`, 8), and `o + e <= len c` is proved at the `i-sys` by `E346`'s facts (F2 and F3 tie `len c` at `i-blen` and `i-bnew`, F5 reads each branch's comparison, F11 adds under its overflow test), so a length taken by `i-blen` of the same cell, or a cell made at a constant length no smaller than the row's, proves with no further fact; `out-cell e`, a `cell e` whose cell was made by `i-bnew` in the block. A cell, offset or extent arriving as a parameter proves nothing unless the block's entry declares its range, as `E346`'s counted loops do, so a one-syscall helper takes the cell and never its address. The result is `tt-i64`, `tt-raw` where the row says so (`mmap`), and for a row that does not return (`exit_group`) the block's declared result type, since no step after it runs. ⚑ 2026-11-22 (§10): a row of result kind `raw` (`mmap`) answers `tt-kres tt-raw`, read only through `t-kres`, so its sign test is the split and no `tt-raw` is compared with an integer. The census at `a170c33b` (§9): of 55 `ti-sys` sites, 37 pass an address; 13 meet the length tie or the path kind as first designed, and 24 need the extent: 16 fixed-size, 1 counted, 2 slices, 5 helpers handed an address | an address is never an integer; the kernel touches no byte outside the cell it is handed; a path is terminated by a routine |
| B5 | `ck-fn` accepts the block under the image's environment: lowered signatures; block signatures, the library's one list read off its constants' `TFn` parameters and results, which `E369`'s S walk and `enforcement/N8`'s check read too (`E369 SPEC:86`); the conformer's leaves at the signatures their bytes fix, `nb-heap-allocated` to `tt-i64` and `nb-start-sp` to `tt-raw` (`x64/mach.chiral:572-599`); and the declarations, port types read through `E300`'s pin reader. ⚑ 2026-11-22 (§10): `CEnv` also holds the image's carrier rows, and inside a block's check a `tt-data` with a row stands outside `tt-word`'s wildcard in both directions, as `tt-addr`, `tt-raw` and `tt-kres` do, so no block passes a `Pool` or an `Env` through a `tt-word` seat and reads it back as one; lowered code's own checks keep `tal-ty=?` as `enforcement/N15` leaves it | the block is typed |
| B6 | the label is new to the image, is no compiler-known name (`E262`'s table), no label the conformer writes (`nb-heap-allocated` and the rest of `x-fin`'s, read off `mach-fin` as `E334` reads them, `E334 SPEC:57`), and not `nb-arena-grow` unless it is the library's block of that name | a program cannot stand in for a library routine or the conformer |
| B7 | the blocks reachable by calls from `nb-arena-grow`, the one block the emitter's encodings call, hold no `i-bnew` and no boxed `i-con`, and call no block that does | the allocator is never re-entered from inside itself (Shard 5). Holds on today's library: the closure is `nb-arena-commit`, `nb-arena-fail`, `nb-get-u64`, `nb-put-u64`, `nb-put-u32`, `nb-sys-mprotect`, none allocating (the audit's walk, §7) |
| B8 | the block is single-assignment, or it is declined by `E301`'s allocator and emits under `rd-param` with its name and reason in the refusal list (question 5); every library block is single-assignment after the rewrite, and §6's library row fails on any library block declined or refused | questions 5 and 6 |
| B9 | `bc-own` is `cv-own`; `bc-named` is `cv-known`, its record judged well formed by `E334`, entered as the label's row in `E334`'s image table, read by every caller's encoder and by `E301`'s checker; the block's `TFn` carries the matching `callconv` (`E334 SPEC:49`), else refused; a `bc-named` block whose certificate is refused fails the compile, since only `cv-own` may reach bytes on slots (C6). `E334` seeds every hand label at `cv-own` by origin (`E334 SPEC:57`) and its J2 refuses a hand label given `cv-known` (`:438`); this rule narrows both to labels with no `bc-named` block, a seat of the last step | a block names its boundary registers, checked through calls |
| B10 | ⚑ 2026-11-22 (§10): a carrier row names a constructor-less type of B5's declarations, a porttype `E383` installs or an empty data; no two rows across the image name one type, the library's counted first, so a program's row for a carrier a library module declares is refused as B6 refuses a library label; its representation's types are those §5a admits | a carrier has one representation, and a program cannot restate the library's |
| B11 | ⚑ 2026-11-22 (§10): an `i-mint` at a `cr-word tt-i64` row, a descriptor, takes a source `E346`'s facts prove non-negative at the mint (F5 reading the branch of a compare against 0), and an `i-mint` at a `cr-rec` row takes each `tt-raw` field from a `tt-raw` | an errno is never minted into a handle, and a record's address keeps its provenance; where the mint sits is J's |

**The connector**, J, a judge at emit beside `arity-offender`: for every row
binding an upper name `u` of type `T` to a block `b`, that is each
`prim2lib-table` row, each `crossing-wraps` row (its `heap-allocated` row
against the signature the conformer's own bytes fix, `x64/mach.chiral:572-588`,
since no block stands behind `nb-heap-allocated`), `nb-arena-grow` at the
signature its encoding fixes (`:552-566`), and each `(extern u T)` of a program
whose `u` is a program block's label, the lowered form of `T` by the lowering's
own translation (`term->ntalty`, `compile-front.chiral:90`) meets `b`'s
parameters and results in count and, position by position, with `b`'s type on the left, a result under `tal-sub?` and a parameter under `tal-ty=?`,
with `tt-str` and `tt-bytes` one cell (`ir.chiral:16-19`; the meaning is the
upper name's, fixed by `E262`). `tt-raw` meets an upper `I64` only at a `crossing-wraps` row, whose upper name binds only outside `(cat A)` (`lib/module/loader.chiral:284-303`), so `mmap`'s base reaches `lib/memory/arena.chiral`, a category C bridge, as an integer; at a `prim2lib-table` row it is refused, and `tt-addr` meets no upper type, a payload address never leaving its block. A mismatch is refused naming `u`, `b`, the
position and both types. Each `cw-entry-fn` entry is built at the crossing's
lowered type and admitted by B5. With `E262` fixing `T` at load, the join is
checked at both ends. ⚑ 2026-11-22 (§11): read "equals `b`'s parameters and results ... under `tal-ty=?`" at every position; `E410`'s SPEC audit (R3) declares `nb-unpack32`'s closed result `tt-rng [0, 4294967295]` on the block bound to `unpack-u32`, which `tal-ty=?` meets with no `tt-i64` (LE-51). A result position holds when `(tal-sub? rb ru)`, the block's result `rb` below the upper name's lowered result `ru`, so a closed `tt-rng` result meets the `tt-i64` that `term->ntalty` gives an upper `I64` (`compile-front.chiral:73-74`, `:79`). Among refined types a result stands only as a `tt-rng` whose `Constraint` holds no symbolic fact: a `tt-len` result and a symbolic `tt-rng` result, each of which `tal-sub?` alone admits at `tt-i64`, are refused naming the position (`E346`'s question 15, `LE64.md:388`). The result rule is sound because the fact runs from the block to its caller: F10 proves it at the block's `t-ret` and B5 admits only a checked block, so it holds on every return; a lowered caller meets it at its upper `I64` and forgets it, losing nothing it had, and a block caller installs it by F7 unsubstituted, a closed fact naming no position. A parameter runs the other way, a lowered caller's `tt-i64` carrying no fact a refined seat could read, so parameters stay under `tal-ty=?`, whose `tt-rng` and `tt-len` arms answer false against every type (`E346`'s commit 2a). `b`'s type is on the left at both relations because `tal-ty=?`'s `tt-word` arm answers true for any right side (`check.chiral:68-77`) and an arrow or a type variable lowers to `tt-word` (`compile-front.chiral:80-81`): with the upper type on the left, a block's `tt-rng` parameter under an upper arrow would pass.

⚑ 2026-11-22 (§10): a block's signature names a floor porttype or an empty
data as the `tt-data X targs` `term->ntalty` gives the upper name
(`compile-front.chiral:77`), and `tal-ty=?`'s nominal arm compares them
(`check.chiral:74-75`), so a carrier meets a carrier of its own name and never
a `tt-i64`. The seam widens by one type: `tt-raw` and `tt-kres k` meet an upper
`I64` only at a `crossing-wraps` row, which is how `mmap`'s word reaches
`arena.chiral` and `mprotect`'s address comes back. J also places every mint:
an `i-mint` at carrier `X` stands only in a block each of whose rows has an
upper result holding `X`, in its type or in a field of a data its type names,
followed through the declarations; a block holding a mint that no row binds,
or bound to a row whose result does not hold `X`, is refused naming the block,
`X` and the row. A peel forges nothing and needs no row. So a capability is
made where the upper level declares a crossing that makes it, `E159`'s `=>`
for a linear one, and a program block may mint only under an extern of its own
whose result holds the carrier.

**The library rewritten:** every hand function (179 at `a170c33b`) onto `LowerBlock` at its typed
signature, every literal tag a named constructor, the twelve renumbered
single-assignment, the five laundering functions onto `tt-raw` and the raw
forms with the arena's slot passed as `tt-raw`, the environment routines' pointer loads at `i-rget`'s `tt-raw`, each one-syscall helper handed an address (`nb-sys-connect`, `nb-sys-bind`, `nb-sys-recvmsg`, `nb-sys-execve`, `nb-sys-execveat`) taking its cell, `nb-sys-poll` refusing a count its cell cannot hold (PRB-177), the two sendall loops (`nb-sock-send-go`, `nb-sock-send-rest`) carrying the cell and declaring `0 <= off <= len` at entry, the path termination moved
into `nb-cstr`, and every wrapper returning its upper name's type (J's census
lists each mismatch before the rewrite and reads zero after). `sys.chiral` and
`bytes.chiral` declare `(cat B) (alt lower)`; `nb-id`, which touches no byte,
moves to an `(cat A)` module of its own. Every block enters `E301`'s label map (question 5).

⚑ 2026-11-22 (§10), the rewrite under the carrier rules and the split:

- **The pool.** `nb-pool-create` reads `mmap`'s word through `t-kres` and
  mints the `Pool` record from the `ok` base and the size; `nb-pool-write`,
  `nb-pool-read` and `nb-pool-close` peel it, so the base reaches the raw copy,
  `nb-pool-zero` and `munmap`'s `raw` argument at `tt-raw`, and the `-8` idiom
  leaves the witness. The memfd's descriptor is minted `Fd` in the branch its
  compare proves non-negative. Every failure arm keeps today's code and exit,
  `nb-arena-fail`'s `exit_group`, which is the reset to safe of
  `records/author-calls.md:821`: no half-made pool reaches the caller, and the
  base exists only in the `ok` block. The witness moves from a 16-byte cell to
  a boxed record, which no code above the floor reads (`Pool` is one word to
  `E265`'s erasure), so each image that links the pool moves and no program
  sees it.
- **The arena.** The committed end is a `tt-raw` loaded and stored at `sw64`
  in the raw slot, rounded up by the `band` arm, and handed to `mprotect` at
  its `raw` argument.
- **The descriptor rows.** `nb-sock-connect`, `nb-sock-connect-in`,
  `nb-sock-listen`, `nb-sock-accept`, `nb-sys-socketpair`, `nb-sock-recv-fd`
  and `nb-pool-create` test the kernel's integer as today and mint `Sock`,
  `LSock` or `Fd` in the branch the compare proves non-negative; each failure
  arm carries the errno into the port's sum as today. A block handed a
  descriptor peels it to `tt-i64` for B4's `int` kind and hands the cap back
  at its own type; `nb-poll2` peels both caps to fill the `pollfd` cell.
- **`nb-id`'s eight rows** become seven blocks in the `(cat A)` module, each
  at the one signature J compares: `nb-id` at `tt-bytes` to `tt-bytes` for
  `str->bytes` and `bytes->str`, which J's one cell admits;
  `nb-adopt-fd`, the mint of `Fd`; `nb-backend-open` and `nb-be-base`, the mint
  and the peel of `Backend`; `nb-seal-arr`, `nb-seal-bytes` and
  `nb-seal-harr`, a peel of the buffer and, for two of them, a mint of the
  array. Six `prim2lib-table` rows are repointed (`erase.chiral:166`, `:170`,
  `:200-201`). `nb-adopt-fd` tests its integer, since B11 admits no mint from a
  word no fact bounds: a negative one takes the reset to safe,
  `exit_group(-EBADF)` through a non-returning block at `Fd`, where `nb-id`
  handed the word back as an `Fd`. `E199`'s fixture `send-badfd` adopts `-1` to provoke
  `EBADF` from `sendmsg` (`tools/test/samples/e199/send-badfd.prog:20`); it
  moves to an unopened non-negative descriptor, which keeps the row's reading.
- **The close rows.** `sock-close`, `lsock-close` and `fd-close` each take a
  block of their own (`nb-sock-close`, `nb-lsock-close`, `nb-fd-close`) that
  peels its cap and calls `nb-sys-close`, which keeps `close` at `tt-i64`; three
  `crossing-wraps` rows are repointed (`crossing-wraps.chiral:55-57`). None
  holds an `i-sys`, so none needs a registry row.
- **The buffers.** `buf-lib`'s allocating routines mint their carrier from the
  cell they make, the three grows among them, and peel a carrier they are
  handed.
- **`Env`.** `nb-env-open` mints it from the `tt-raw` it computes off
  `nb-start-sp`; `nb-env-view` peels it for `nb-env-scan`'s loads.

### 5b. Position sweep

A block builds, indexes and crosses: it reaches registers, memory and the
kernel. The positions are swept in [[banks/attack-position]]; each class
below is answered.

**Shard 7, the crossing** (`docs/banks/attack-position.md:224-263`). The shard's classes added since 2026-11-18 (`:240-263`: the socket file, abstract names, accept, error arms, the control's truncation, count and kind, close-on-exec, flags, seals and the peer's sizes and offsets, accept floods, pid reuse, credentials) are each held by the row the bank names (`sys-face/SF5`, `SF15`, `shrednet/SN3`, `SN4`, `SN14`, `SN43`, `E199`, `memory-discipline/M15`); the rewrite moves no routine's behaviour (⚑ 2026-11-22, §10: but `adopt-fd`'s on a negative word) and the gate keeps every phase that runs hand code green, so a block changes none. The classes it reaches:

| class | CWE | today at `file:line` | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | a length argument is any register (`sys.chiral:18-23` reads `blen` of the cell by convention); 16 sites hand a struct with no length argument, and `nb-sys-poll` takes a count unrelated to its cell (PRB-177) | type: B4's `cell e`, the extent the row states, a length, a constant or a count times a stride, proved inside the cell by `E346`'s facts; the upper seat's size is `M16`'s |
| the kernel writes into an immutable or shared cell | 471 | PRB-195, `nb-poll` writing a caller's cell | type: B4's `out-cell` kind admits only a cell the block made; the caller's type is `M16`'s |
| a name declared at a type the routine does not keep | 686, 843 | nothing compares the routine with the name (§2, the routes) | gate: J over every row, both ends with `E262` |
| a value forged from an integer at an address or handle | 822, 843 | five functions pass an integer as a cell (§2) | type: `tt-addr` only from `i-bptr`, `tt-raw` only from a syscall row or a parameter, neither related to `tt-word`; the handle side is `E262`'s pin and `CK31`'s linearity. ⚑ 2026-11-22 (§10): at the floor a carrier is made only by `i-mint`, in a block J binds to a row whose result holds it, a descriptor from a word proved non-negative (B11), the pool's base from a `tt-raw` into a record no form writes; a carrier with a row stays outside `tt-word` inside a block (B5) |
| an argument truncated at the crossing | 197, 681 | rows carry a name and a number (`sys-check.chiral:17`) | gate: `SC8`'s width column, read by B4 once it lands |
| a path without its terminator, or with an interior zero byte | 170, 158 | the caller terminates (`sys.chiral:27-29`) | type: B4's `path` kind admits only `nb-cstr`'s result |
| a kernel error code read as a value; one exit code carrying two meanings | 393, 252 | `nb-arena-fail` exits with `-22` from the pool (`sys.chiral:1335`) | errors as values, the errors-as-values arc, as the bank states; the rewrite keeps each code and moves none. ⚑ 2026-11-22 (§10): at the floor, `mmap`'s errno never becomes an address (`t-kres` binds the address in its `ok` block alone) and no errno becomes a descriptor (B11); `adopt-fd` of a negative word now exits `-EBADF` where it handed back an `Fd` |
| a value read twice from shared memory | 367 | `pool-create` maps `MAP_SHARED` (`sys.chiral:1356`) | `memory-discipline/M15`, as the bank states |
| a call the effect row did not grant | 862 | `E76` and H8 at emit | gate: B4 at admission, `E76` at emit, H8; a program block holding a syscall needs a registry row, and who widens the registry is `syscall-custody/SC4`'s |
| a routine builds a constructor at the wrong tag or field order | 843 | PRB-190 | construction: a typed `i-con` names its constructor; erase reads the tag from the declaration (question 8) |
| the kernel reads pointers inside a cell it was handed (`execve`'s argument vector, a socket address, a poll array) | 822 | `nb-argv-fill` stores payload addresses into a cell through `nb-put-ptr` (`sys.chiral:1789-1792`); `nb-sys-send-fd` and `nb-sock-recv-fd` build a `msghdr` whose `iov_base` and `msg_control` are payload addresses | limit: the kernel reads interior words the type of a byte cell cannot describe; held by the routine's construction, in a `(cat B)` module, and named for `M16`'s mutable cell types |

**Shard 8, a program nobody trusted** (`:142-173`), the classes a block
reaches:

| class | today | held by |
|---|---|---|
| an escape: an unsafe extern, a computed jump, a write to code | no program block exists | construction for the jump: a block calls by label alone, and no form calls through a register (`LE54.md:74`); gate for the extern: J; limit for a write to code: the image is one read-write-execute segment (MD-17), and a block that writes memory is `(cat B)` by B3, visible to `enforcement/N75`'s battery |
| an effect outside the declared row | `E76`, H8 | as the crossing row above |
| a handle leaked or closed twice | linearity is upper's | limit, `(cat B)`; usage tags are `CM10`'s |
| a checker bomb | `ck-fn` is one forward walk | construction: no normalization at the lower level, so the check is linear in the block's text |
| a run that never halts | fuel is upper's | `enforcement/N74` |
| a construct that triggers an open soundness hole | no program block exists | limit: PRB-74's `tt-word` wildcard (`check.chiral:68-77`) reaches a block, since a parameter declared `tt-word` passes J against any upper type and `ck-fn` against any operand, so a block can read an integer as a byte cell (⚑ 2026-11-22, §10: not as an address, a kernel word or a carrier with a row, which B5 keeps outside the wildcard inside a block); a block holding a byte instruction is `(cat B)` by B3, the wildcard's repair is `enforcement/N15` (`records/author-calls.md:541`), and `N75`'s detector for PRB-74 covers blocks |
| a probe for ambient authority | `E76`, H8 | gate: a block reaches the kernel only through an `i-sys` its registry row admits (B4) |
| a speculative-execution gadget; a cache probe loop; rowhammer patterns | no program block exists | the gadget: limit, as Shard 6 below, until `records/author-calls.md:656` is ruled; the probe loop and rowhammer: construction, no form holds a flush instruction |
| every other class of the shard (resource growth, flow under a secret, a different answer on a second run, an output that does not parse, a crash at an edge input, a declared property, source that reads differently, a dormant trigger, behaviour under observation, an output bomb, a fault under injection, a platform-dependent result, a well-typed lie) | `N75`'s battery, unbuilt | gate: `N75` runs over the program's image whatever wrote it, so a block changes none of these; secret flow inside a block is question 11 |

**Shard 6, the index** (`:131-134`): an index out of range, 129, 125, 787, a range compared without its floor, 839, an
offset plus a length that wraps before the comparison, 190, 680, a secret index as an address, 208, and a speculated access past the check, 1342. Today every byte instruction and every syscall extent at the
lower level is unchecked. Held: limit, `(cat B)` by B3, a `(cat A)` module
refusing it; the proof of each index is `E346` (`LE64`), whose F5 gives each branch its floor and F11 tests overflow before it adds, and B4's extents rest on the same facts; a secret index stays `E346`'s named limit; speculation is a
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

- **Elements:** one. The forms are drawn from what the 179 functions need
  (§2), the admission rules and the connector read the forms, and the
  library's rewrite is the census that proves the forms suffice; each part
  constrains the others.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Checked lower-level blocks, the hand library among them**: a def at LowerBlock, a closed literal tree of the lower level's constructors, is a block; admitted on every compile by B1 to B11 (literal text, the lower altitude, category B for any byte, address, raw or syscall form, each syscall argument of its registry row's kind with every extent proved inside its cell, ck-fn under the image's environment, a label no program may take from the library, no allocation beneath the emitter's arena calls, single assignment, a boundary named by a convention record, one representation per floor carrier, a descriptor minted only from a word proved non-negative); a connector judge J compares every upper name bound to a block with the block's signature and admits a mint only in a block bound to rows whose result holds the carrier. TalTy gains tt-addr, tt-raw and tt-kres outside tt-word; Instr gains i-sys, i-bptr, i-rget, i-rput, i-mint, i-peel; TalTerm gains t-kres, the kernel's value-or-errno split; a LowerCarrier row gives each porttype or empty data its floor representation, the pool's base kept at tt-raw in a typed record; TInstr gains ti-rput. Every hand function in sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as a typed single-assignment block, checked at the compiler's self-compile and carried as data, every block on the allocator, one it refuses on slots with its name and reason gated | primitive | TAL's typed register file (TALTOPLAS); WebAssembly validation at load (WASMVALALG); Jasmin's register naming at boundaries and fixed operands, regalloc2's operand constraints (FD-202); FD-14, FD-175 | PAPER | records/author-calls.md:769's block grain under :776 and :788: the lower level was described as typed and authored while every authored function at it was untyped, and the lowering connector's named failure, an untyped bottom, was the hand library. One route, one checker and one connector for the compiler's blocks and a program's. Designed by lowering-and-emit/LE56 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Checked blocks: LowerBlock, BConv and LowerCarrier in ssa.chiral; tt-addr, tt-raw, tt-kres; i-sys, i-bptr, i-rget, i-rput, i-mint, i-peel and t-kres through erased-nf, reify, ir, emit-core and the x64 encoder (ti-rget built by E392, ti-rput added); the block and carrier reader in the front half; admission B1 to B11 with check.chiral's sys-face rules, B4's extents and B11's non-negative descriptor on E346's facts; the registry rows' argument kinds and extents in target-linux.manifest; connector judge J at emit, with the mint placement; sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as typed blocks at (cat B) (alt lower), the pool's witness a typed record, nb-id split into seven blocks at (cat A), three close blocks, nb-cstr added; ti-conn and ti-ncase retired; blocks into E301's label map and allocator, refusals in its PlRef list, and E334's image table | lowering-and-emit/LE56, records/author-calls.md:769, :776, :788, FD-202 | SH |`
- ⚑ 2026-11-22 (§10): both rows above carry the revisit's forms and rules (`tt-kres`, `t-kres`, `i-mint`, `i-peel`, `LowerCarrier`, B10, B11, J's mint placement, the pool's record, `nb-id`'s seven blocks, the three close blocks). The catalog and ledger cells written at the mint carry the earlier text.
- **Question 5, ruled (a)** (`records/author-calls.md:788`). The catalog row's
  last clause, the ledger row's `E301` clause, the library row's refusal pin,
  the size's `E301` seat and step 6 carry the ruling; nothing in this packet
  waits on an open call. Owed rows (5) and (6) amend the two lines that
  describe the untyped library once step 6 lands.
- **The gate**, a new phase numbered at SPEC:
  - **Admission rows**, one fixture block each, refused with its rule named:
    a computed term (B1); a block in a module with no coordinate and one at
    `(alt upper)` (B2); a byte instruction and a syscall in `(cat A)` (B3); an
    integer at a `cell` argument, a length from another cell, a caller's cell
    at an `out-cell` argument, an unterminated path, a syscall in an
    unregistered block, a constant extent past a smaller cell, a slice whose offset no fact bounds, a count past its cell, an address handed in as a parameter (B4); an ill-typed block (B5); a program block named
    `nb-sys-write`, one named `str-cat` and one named `nb-heap-allocated`
    (B6); a block whose `TFn` carries `cv-own` under `bc-named` (B9); an allocating callee beneath
    `nb-arena-grow` (B7); a `bc-named` record with two arguments in one
    register (B9).
  - **Accept rows:** a program block in `(cat A)` adding two integers, called
    through `(extern u (-> I64 I64 I64))`, exits 42; a `(cat B)` program
    block writing through a registered crossing's block, exits 42; after `E301`, a program block that redefines a register runs on `rd-param`, exits 42, and stands in the refusal list with its name and the decline (B8).
  - **The connector:** a program extern declared `(-> Str I64)` over a block
    taking `tt-i64` refused naming the position; J's census over the
    library's rows printed, zero mismatches, with the count before the rewrite
    recorded. ⚑ 2026-11-22 (§11), J's result arm: an extern `(-> I64 I64)` over a block declaring a closed `tt-rng [0, 255]` result, which F10 proves from `band` with 255, admitted and run, exit 42; the same extern over a block declaring a `tt-rng [0, 255]` parameter, refused naming position 0; an extern `(-> (-> I64 I64) I64)` over a block declaring `tt-rng [0, 255]` at position 0, refused naming it (the operand order); after `E363`'s F10e, a symbolic `tt-rng` result refused naming the position (`E346`'s B9). Mutants: the result arm under `tal-ty=?` (the closed result refused); parameters under `tal-sub?` (the refined parameter compiles); `tal-ty=?` read with the upper type on the left (the parameter under the arrow compiles); the closed-only clause dropped (B9's symbolic result compiles).
  - **The library:** every block admitted, the count printed; `LE59`'s walker
    reads zero redefinitions; every phase that runs hand code stays green
    (sockets, pty, pool, run-bounded, cgroup, buffers, environment); after `E301`, Phase
    98's A1 and A2 run over every library block, and the row prints the count of library blocks the allocator placed beside the admitted count, equal, and `E301`'s refusal list over the library, each entry's block, walk index and reason, pinned at zero: a block the allocator declines or `place-check` refuses still runs on `rd-param` and fails this row by name.
  - **Mutants**, each a substitution `cmp -s`'d against its base: J dropped
    (the mismatch compiles); B5 dropped (the ill-typed block compiles); B4's
    length tie dropped; B4's extent proof dropped (the oversize constant compiles); B3 dropped; B1 admitting a `let`; B7 dropped; `tt-addr`
    related to `tt-word` (an integer at a `cell` argument compiles); one library block's label struck from the label map (the placed count reads one short, since the block falls to slots unreported); the refusal list emptied before it is returned (B8's accept row reads no entry).
  - **Images:** every corpus ELF compared to step 0's; the moves are the
    wrappers' corrected results and the renumbered frames under slot
    emission, each listed; the BUILD RULE converges at `C1 == C2`.
  - ⚑ 2026-11-22 (§10), **the revisit's rows.** Refused, each naming its
    rule: a `tt-kres` compared with an integer and one passed at a `raw`
    argument (B4); a program's carrier row for `Fd`, two rows naming one type,
    a row naming a data with constructors, a row at `tt-word` (B10); a
    descriptor minted from a parameter no fact bounds and from a word in a
    compare's negative branch (B11); a mint in a block bound to a row whose
    result does not hold the carrier, and one in a block no row binds (J); a
    `Pool` passed at a `tt-word` seat inside a block (B5). Accepted: the pool
    round trip (`e120_pool_roundtrip`, 42) and a write past the bound (exit
    234, `nb-arena-fail`'s `-22`) on typed blocks; `adopt-fd` of `-1` exiting
    247 (`-EBADF`); `send-badfd` reading `EBADF` with its descriptor moved; a
    fixture block mapping zero bytes, whose `mmap` answers `-EINVAL`, taking
    `t-kres`'s `err` arm and exiting 234. Mutants: `t-kres`'s window dropped so
    every word is `ok` (the zero-length fixture takes `ok`); B11's fact dropped (the negative mint
    compiles); B5's carrier exclusion dropped (the `tt-word` launder
    compiles); J's mint placement dropped (the unbound mint compiles).
- **Size:** about 1,320 lines of compiler code (forms and carriers 140, `ti-rget` already built, the
  encoder 40, the reader 250, admission and the sys-face rules 360 with B4's extents, J 190, the
  manifest's argument kinds, extents and their reader 160 with about 55 row edits,
  `E301` and `E334` seats 80, `nb-cstr` 40, retiring `ti-conn` and
  `ti-ncase` 60); the library rewrite replaces 4,836 lines with about 6,000,
  the typed form carrying a type on each of 2,626 `t-seq` instructions
  (§9; `LE51.md:76` read 2,305) and on every parameter; the gate about 950 (fixtures 450,
  script 300, J's census and the walker 200). Steps in order: the forms and
  their carriers; the reader and admission with fixtures, the library still
  erased, after `E346`'s steps 1 to 4; J with its census; the library rewritten, one file per step; the
  library delivered as checked data with the old constants deleted; blocks into
  `E301`'s label map and allocator, the refusal pin, and B9's records, after `E301`, with owed rows (5) and (6)'s
  amendments in the same commit. Each step touching `lib/` owes
  the BUILD RULE. The basis is §2's counts.
  ⚑ 2026-11-22 (§10): about 300 lines more of compiler code (`tt-kres`,
  `t-kres`, `i-mint` and `i-peel` through every walk 90, the carrier reader
  and B10 40, B11 on `E346`'s facts 40, J's mint placement 50, the record's
  erasure 50, the `band` arm and `i-rput`'s value 30), about 70 library lines
  (`nb-id`'s six new blocks, the three close blocks, `nb-adopt-fd`'s test; the
  pool's witness 14 lines shorter at the erased form, as the probe's patch
  reads), and about 150 of gate.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** in this arc, a proof of each index a lower-level byte instruction
  reads or writes, so a block holding one can be category A (question 7, Shard
  6): opened as `lowering-and-emit/LE64` (`docs/arcs/lowering-and-emit-arc.md:705`).
  **(2)** in [[bug-classes]], the two classes of §5b. **(3)** in this arc, a
  user-level context switch at the block grain: a block that moves `rsp` and
  `rbp`, with a convention whose universe holds them and a checker rule for
  the switch, found by the DESIGN audit (question 4). **(4)** `CM15`'s row
  widened to name the kernel-side syscall entry and the block convention its
  boundary declares (question 4). **(5)** an amendment to
  `docs/implementation/rd-packed-cert.md` point 2 (`:40-43`), appended beneath the ratified sentence, which stays as written: the exemption holds for untyped hand code and lapses for typed hand functions by `records/author-calls.md:788`; a `doc-audit` of that file now, the note pointing forward, and the tense made current by step 6. **(6)** a `revisit` of `emitted-speed/X19` against `:788` (AMEND): `:287` and `:539-542` keep hand code off the allocator "whether or not it happens to be single-assignment", which now holds for untyped hand code alone; `E301 SPEC:67`'s map, whose domain is the lowered defs, gains the blocks at step 6 here, not in `E301`'s own build.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51`
  (`E330`), `LE52` (`E319`), `LE54` (`E334`), `LE55` (`E336`), `LE58`, `LE59`,
  `LE64` (`E346`), `LE65`, `LE72` (`E369`), `LE84` (`E392`);
  [[arcs/emitted-speed-arc]] `X19` (`E301`), `X23`; [[arcs/enforcement-arc]]
  `N8`, `N70` (`E262`), `N74`, `N75`; [[arcs/chirality-machine-arc]] `CM7`,
  `CM10`, `CM15`, `CM24`; [[arcs/syscall-custody-arc]] `SC4`, `SC8`;
  [[arcs/memory-discipline-arc]] `M15`, `M16`; `records/findings.md` FD-14,
  FD-175, FD-202.

Every `E#` named here is minted. Owed row (1) is opened as `LE64` (`E346`),
(2) in `docs/definitions/bug-classes.md` (`:577`, the `-8` idiom a route of `:469`, `:562`), (3) as `LE65` (`docs/arcs/lowering-and-emit-arc.md:706`), (4) as the ⚑ on `CM15` (`docs/arcs/chirality-machine-arc.md:237`); (5) and (6) are owed.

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

⚑ 2026-11-22: this section's `sys.chiral` lines are `c33b7022`'s. At `a170c33b` each line past `:1021` there sits 317 lower (`E199`, `E339`) and each from `:453` to `:1021` 16 lower, so `:514`, `:536`, `:771` read `:530`, `:552`, `:787`; and `nb-sys-bind`'s address, like `nb-sys-connect`'s, reaches its `i-sys` as a parameter, so the rewrite hands each helper the packed cell rather than taking `i-blen` in the caller (§5a, B4; §9).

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

## 9. DESIGN re-audit, 2026-11-22

Run by `pipeline-audit` against the bundle of `tools/pack/pack.py
lowering-and-emit/LE56 --audit design`, after `records/author-calls.md:788`
ruled question 5 (a). Read at `61c495dd`; `E392` landed during the run, so
every count and `lib/` line below is re-taken at `a170c33b`, where `git status
--short lib/` is empty. Verdict: **PASS**, 35 FIXes, no FLAG. Probes and logs:
`records/probes/session-5ac3cc62-le56-audit.tar.xz`.

**What held.**

- **The census.** A walk over the three files (`walk.py` in the archive), run
  first at `c33b7022`, reproduces §8 to the site: 162 functions, 535 literal
  callees, twelve reusing functions and 164 sites. At `a170c33b` it reads 179
  (129, 46, 4), all distinct; 585 literal callees (532, 46, 7), every one a hand
  function but `nb-start-sp`; every body a closed literal tree, `sw8` the one
  new atom; the same twelve functions and 164 sites, none among the seventeen
  added by `E199` (2), `E339` (5) and `E392` (10); `nb-arena-grow` and its B7
  closure unchanged.
- **`E384` and `E395`.** Both are closure conversion's
  (`lib/lowering/upper/closconv.chiral`) and touch no file this design cites
  at a cited line: `compile-back.chiral:184-193` and `compile-front.chiral:90`
  stand, and `compile-emit.chiral`'s judges did not move (the design's lines
  were one short since before `c33b7022`; FIX 13). The e126 measure was re-run
  on their compiler (FIX 9).
- **Phantom feature.** `E392` built the erased `ti-rget` at this design's
  spelling and `sw8` (`ir.chiral:40`, `slot-width.chiral:7-10`), so §5a now
  adds `ti-rput` alone among the erased forms; the typed `i-rget`, `i-rput`,
  `tt-raw` and the sys face stay this row's, as `E392`'s SPEC leaves them
  (`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:408-409`). No
  other element holds a typed hand library, a program route or a join judge.
- **Shapes and the call.** A to D, D1 and D2 stand; the ruling changes no
  shape and settles step 6.
- **Position sweep.** Shards 5, 7, 8 and 6 answered, the two grown since
  2026-11-18 (Shard 7 at the bank's `:240-263`, Shard 6's 839, 190, 680, 208)
  answered in place (FIXes 27, 28).

**FIXes made in place.**

1. Header: date, the re-measure at `a170c33b`, paths still under `tal/`.
2. §1: `:788` among the rulings.
3. §2: the `sys.chiral` row re-counted (3,707 L, 129 at `:3657`, `ti-rget` 6).
4. §2: the calls are closed but for `nb-start-sp`, a conformer leaf `E392` added (`x64/mach.chiral:590-599`).
5. §2: twelve of 175; the type-change sites at `:530`, `:552`, `:787`, `:1793`, `:1796`.
6. §2: the pool's raw-address lines moved by 317.
7. §2: 54 crossing rows to 50 targets, `nb-heap-allocated` at `crossing-wraps.chiral:70`; the conformer route row gains `nb-start-sp`.
8. §2: the 2026-08-02 exemption named as lapsing by `:788`.
9. §2: the cost re-measured on shredtower at `a170c33b`: 738 lines, 35,407 B, 41 to 44 ms at 21 MB, ELF 86,420 B.
10. §2: Shard 7's span is `:224-263`.
11. §3: 179 functions, 53 crossing rows, item 6 under `:788`.
12. Shape A: B1's literal set takes `sw8`, `E346`'s `Bx` and `refine.chiral`'s `Constraint` and `SymOp` for `tt-rng` seats, settling the first of §8's `E369` items; the walk over 179.
13. §2: `compile-emit.chiral`'s five judges sit at `:455`, `:458`, `:461`, `:464`, `:467`, and question 2's `first-dup-go` at `:464`.
14. Shape D1 and D2: costs re-based; fifteen importers, not eleven, the 2026-11-18 count having missed four gate samples under `tools/test/samples/`.
15. Question 4: the context switch is `LE65` (`:804` ruled its consumer); `CM15` carries the ⚑.
16. Question 5: RESOLVED (a), carried as the label map, `rd-param` with a `PlRef`, the A2 and library-row readers, `pk-refuse` for a labelled block, C6 for `bc-named`; program blocks by the row's one route, not by `:788`.
17. Question 6: unconditional.
18. Question 9: after `E346`'s steps 1 to 4, before its 5 and 6; `E393` and `E408` either order.
19. Question 11: unconditional; V3's reach restated.
20. §5a forms: `ti-rget` exists, its `off` width-scaled as `ti-sget`'s is; `i-rget` carries `rty`, `tt-raw` only at `sw64` from a `tt-raw` base, the initial stack's pointers `E392` reads.
21. §5a: `nb-argv-fill`'s line.
22. B4: the census at `a170c33b` found 24 of 37 address-passing `ti-sys` sites no kind admitted (16 structs with no length argument, `poll`'s count, two sendall slices, five helpers handed an address). `cell e` now states the extent per row and proves `o + e <= len c` by `E346`'s facts, precedent `bpf_verifier`'s size argument checked against its memory argument (`LXBPFH:738`, `:741`; `LXBPFVERC:7570`, pinned by FD-214); a row that does not return types its result at the block's, settling `nb-bounds-fail` in `nb-bslice`'s trap arm, the third `E369` item.
23. B5: the library's signature list, read by `E369`'s S and `N8`, the second `E369` item; the conformer leaves' signatures.
24. B8: declines go to `rd-param` with their `PlRef`; the library is single-assignment.
25. J: `tt-raw` meets an upper `I64` only at a crossing row, bound only outside `(cat A)`, so `mmap`'s base reaches `arena.chiral` as a C bridge; `tt-addr` never crosses. As written, J refused the `mmap` row.
26. The library rewritten: unconditional, count-free, the helpers taking their cells, `poll` guarded, the sendall loops' invariant, the environment loads.
27. §5b Shard 7: the classes added since 2026-11-18 held by their owning rows; the first row on B4's extents; the interior-pointer row names the `msghdr` builders.
28. §5b Shard 6: 839, 190, 680 and 208 answered.
29. §6: the catalog row count-free, with extents, `ti-rput` and the gated refusal, under `:788`.
30. §6: the ledger row on `E392`'s `ti-rget`, B4's extents, `E301`'s map and refusal list.
31. §6: "Rows held on question 5" replaced by the ruling.
32. §6 gate: four B4 refusal rows, B8's accept row, the library row's placed count and refusal pin, three mutants.
33. §6 size and steps re-based: 4,836 lines, 2,626 `t-seq`, admission after `E346`'s steps 1 to 4, step 6 carrying owed rows (5) and (6).
34. §6: owed rows (5), the appended amendment to `rd-packed-cert.md:40-43` by a `doc-audit`, and (6), a `revisit` of `emitted-speed/X19` against `:788` for `:287` and `:539-542`; rows (2) to (4) recorded as opened.
35. §8: a note that its `sys.chiral` lines are `c33b7022`'s, and that `nb-sys-bind` and `nb-sys-connect` take the packed cell.

**Prior art.** FD-14, FD-175 and FD-202 as before; FD-214's pins carry
B4's extent, the eBPF verifier's helper check, which bounds a size argument
against its memory argument by the register's proved range. No new query was
run; the `asm` operand-constraint shapes stay unpinned and owed (§2).

**Next step.** The mint: `tools/pack/pack.py lowering-and-emit/LE56 --mint`,
then the session opens owed rows (5) and (6).

⚑ *2026-11-22: minted `E410`. Owed after the mint (§6 rows 5 and 6): a `doc-audit` of `docs/implementation/rd-packed-cert.md` appending the `:788` amendment beneath `:40-43`, and a `revisit` of `emitted-speed/X19` against `:788` for `:287` and `:539-542`.*

## 10. Revisit, 2026-11-22: `E410`'s SPEC run

Run by `revisit` at `79d4a83c`. **Trigger**, read first:
`docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md` §2, status
blocked, with its walkers in `records/probes/session-5ac3cc62-e410-spec.tar.xz`.
R1: the pool's `mmap` base is tested against 0, stored into a byte cell and
read back as an integer, with no typed route back to a raw address. R2:
`E383` (`4e744209`, after §9's re-audit) carries every porttype as
`nt-data X nil`, so the library rows whose types hold one cannot type under
§5a. `git diff a170c33b 79d4a83c -- lib/lowering/tal` is empty; the hand
library is 179 functions (129, 46, 4 by `grep -c '(ti-fn "'`), the count §5a
and §9 state; §8's 162 is `c33b7022`'s and is dated there.

**Verdict: AMEND.** Shape A with Shape D2 and questions 1 to 17 hold. The
forms, B3, B4, B5, J and the library's rewrite are corrected in place under
`⚑`, B10 and B11 join the admission table, and §5b's Shard 7 and 8 rows and
§6's packet, gate and size carry the change.

**Measured**, on shredtower through `tools/contain/remote.sh -c HEAD`,
archived with sources and logs in `records/probes/session-5ac3cc62-le56-rv.tar.xz`:

- **The reach of R2.** 15 constructor-less carriers: ten porttypes, nine
  under `lib/` and `Backend` at `prog/prapanca/backend.chiral:32`, and the
  five empty buffer datas of `lib/memory/buf.chiral:34-38`. 41 of the 92 library rows,
  to 34 blocks, bind an upper name whose type holds one, in a parameter, the
  result, or a field of the result's data: 19 prim rows and 22 crossing rows.
  19 of them return a carrier their parameters do not hold, and the three
  grows return a fresh cell at their carrier. The SPEC counted 15, the rows
  whose signature names a porttype; the rest are `buf-lib`'s rows, `Backend`'s
  five and the crossings whose result data holds a porttype (`sock-connect`,
  `socketpair`, `sock-listen`, `pool-create`). Two blocks sit under rows of
  different carrier types: `nb-id` and `nb-sys-close` (§2).
- **The reach of R1.** Two places hold a raw address in memory: the pool's
  byte cell, and the arena's raw slot, whose committed end is stored at
  `sys.chiral:159`, reloaded at `:183` and rounded up by `band` at `:194`. §5a
  as written held a rule for neither the `band` nor the store of an address.
- **The record witness runs.** `pool-witness.patch` rewrote the four pool
  routines' erased forms: the witness a boxed two-field record by `ti-cona`,
  read by a one-branch boxed `ti-tcase`, and `mmap`'s word split at
  `[-4095, -1]`. The base binary `bin/chirality-bin` (2,302,356 B) and C1, built
  from the patched blob of `prog/compiler.prog` (2,302,356 B, differing from the
  base): `e120_pool_roundtrip` exits 42 under both, `e199/send-ok` 42 and 42,
  `e199/send-closed` 42 and 42, and a write past the bound 234 and 234
  (`nb-arena-fail`'s `-22`). Each image moved at an equal size. The `mmap`
  error arm was not provoked.

**R1, the rule chosen: the base kept in a typed record.** `Pool`'s floor
representation is `cr-rec (tt-raw tt-i64)`: minted from `t-kres`'s `ok` base
and the size, peeled to a `tt-raw` and a `tt-i64`. A record has no store form
and stands outside `tt-word` inside a block, so the base read back is the base
minted, at its type. `mmap` answers `tt-kres tt-raw`, split by `t-kres` on the
kernel's errno window, so its sign test is the split and the address exists
only in the `ok` block. The arena's slot is raw memory: `i-rput` stores a
`tt-raw` at `sw64` there and `i-rget` reloads it, under the category B hold the
initial stack already rests on, and `band` of a `tt-raw` and a `tt-i64` gives
its round-up.

**R2, the rules chosen: a carrier row, two retyping forms, and every mint
placed.** A block names a porttype as `E383` carries it, `tt-data X targs`,
and J compares that with the upper name by `tal-ty=?`'s nominal arm, so a
carrier never meets a `tt-i64`. A `LowerCarrier` row states once per image the
word behind each carrier a block mints or peels (B10). `i-peel` reads that word
and needs no warrant. `i-mint` makes a carrier only in a block J binds to rows
whose result holds it, so a capability is made where the upper level declares
a crossing that makes it, and a descriptor only from a word `E346`'s facts
prove non-negative (B11), so no errno becomes a handle. `nb-id`'s eight rows
become seven blocks, one signature each, and the shared close becomes three
blocks over `nb-sys-close`.

**Weighed and not taken**, from the SPEC's list: a seam under which a carrier
meets a block's `tt-i64` at a library row would leave every carrier an integer
inside its block, so a descriptor could be minted from any word and the floor
would stay untyped where the upper level types; `i-rget` minting `tt-raw` from
a `tt-addr` base would make every byte cell, written by any `i-bput`, a source
of addresses; a handle argument kind at a syscall's descriptor is subsumed by
the peel and `int`, one rule fewer. The value-or-errno kind is taken for the
`raw` rows alone: a descriptor is an integer, so the compare already gives B11
its fact.

**The reset to safe** (`records/author-calls.md:821`). Each failure arm these
rules touch ends in a safe state: `t-kres`'s `err` block holds no address; the
pool's failures take `nb-arena-fail`'s `exit_group` as today, so no half-made
pool reaches its caller; the descriptor rows' failures carry the errno into the
port's sum and mint nothing; `adopt-fd` of a negative word, which B11 refuses
to mint, exits `-EBADF` where `nb-id` handed it back as an `Fd`. That last is
the one behaviour that moves, and `E199`'s `send-badfd` fixture moves with it.

**Limit kept.** The pool record's size is tied to the mapped length by the
block's construction alone, as every raw-region write is, under B3's
category B; `M15` and `M16` keep their rows.

**Prior art.** FD-214's pin of the Linux eBPF verifier types a helper's
error-or-size result with `-MAX_ERRNO` as its floor (`LXBPFVERC:10196-10197`),
a value-or-errno result typed at a verifier, which `t-kres` follows; FD-14's
TAL types every word of a register file and a heap record, the record witness's
ground. Queries: `records/findings.md` for `rustix`, `MAX_ERRNO`, `-4095` and
`value-or-errno` returned nothing, and `.planning/sources/` for `MAX_ERRNO`
returned only the eBPF verifier's pins. Owed, unpinned: Linux's
`include/linux/err.h` (`MAX_ERRNO`, `IS_ERR_VALUE`), musl's `__syscall_ret`,
rustix's owned-descriptor returns and Go's `syscall` errno split.

**Next step.** The `E410` SPEC re-run seats this section: the forms at step 1,
the carrier reader and B10 at step 2a, B4's `raw` kind and B11 at step 2b, J's
mint placement at steps 3 and 4c, `nb-id`'s seven blocks at step 4a, the pool,
the arena, the descriptor rows and the close blocks at steps 4b1 and 4b2, and
the gate rows of §6. Owed to the session: the catalog and ledger cells, which
carry the packet's earlier text, and `E199`'s fixture move, which the SPEC
plans.

## 11. Revisit, 2026-11-22: `E346`'s question 15 narrowed

Run by `revisit` at `eef3ecd0`, connector J alone. **Trigger**, read first:
LE-50 (`records/lowering-and-emit.md`), which narrowed `E346`'s question 15
(`docs/arcs/parts/lowering-and-emit-LE64.md:388`,
`docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:298-299`) so a
closed `tt-rng` result stands on a block J binds, and `E410`'s audited SPEC
(`docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md` §2 R3, §3
step 0 and step 3, rows J7 and J8, mutants MJR and MQ), which declares
`nb-unpack32`'s result `tt-rng [0, 4294967295]` at step 4a and holds that step
and J's result arm on this revisit. J read "equals ... under `tal-ty=?`" at
every position (§5a), and `tal-ty=?` meets a `tt-rng` with nothing.

**Verdict: AMEND.** J's shape holds: one judge at emit over every row and
extern binding an upper name to a block, the seam for `tt-raw` and `tt-kres`,
the mint placement. Its position rule is corrected in place under `⚑` in §5a,
and §6's connector gate carries the rows and mutants. The mint packet's
catalog and ledger text names no relation and stands.

**The rule.** `b`'s type on the left at every position. A result holds when
`(tal-sub? rb ru)`, and among refined types only as a `tt-rng` whose
`Constraint` holds no symbolic fact; a parameter holds when `(tal-ty=? pb pu)`.

**Soundness.** A result fact flows out of the block. F10 meets the declared
result at the block's `t-ret` and B5 admits only a block `ck-fn` accepts, so
every return carries the fact. A lowered caller holds the upper name's `I64`
as `tt-i64` (`compile-front.chiral:73-74`, a refinement dropped to its base at
`:79`) and forgets the fact, losing nothing it had; a block caller installs it
by F7 with no substitution, since a closed fact names no position. A
`tt-len` result and a symbolic `tt-rng` result name a callee position, which
F7 would have to re-key, so they stay refused at J (question 15's result half)
though `tal-sub?` would admit either at `tt-i64` (`LE64.md:405-408`). A
parameter fact would flow in, and a lowered caller's `tt-i64` proves nothing a
refined seat reads, so parameters keep `tal-ty=?`, whose refined arms answer
false against every type (`E346`'s commit 2a).

**The operand order**, found in reach of the trigger. `tal-ty=?`'s `tt-word`
arm answers true for any right side (`lib/lowering/tal/check.chiral:68-77`),
and `term->ntalty` gives `tt-word` for an arrow and for a type variable
(`compile-front.chiral:80-81`). With the upper type on the left, an extern
`(-> (-> I64 I64) I64)` over a block declaring `tt-rng [0, 255]` at position 0
passes, and question 15's parameter half is not held by construction. With
`b`'s type on the left the refined arm answers first and refuses it. The same
order makes `E410`'s MQ redden J8: `(tal-sub? (tt-i64) (tt-rng c))` is false,
so a mutant reading the upper type first would leave J8 refused and survive.
`tal-sub?` refuses a refined type against `tt-word` in either direction
(`LE64.md:407-408`), so the result arm needs no further clause.

**No probe.** Each claim reads `check.chiral:68-77` and
`compile-front.chiral:71-81` at HEAD; `tal-sub?` and the refined arms are
`E346`'s commit 2a, unbuilt, so there is nothing yet to run.

**Prior art.** FD-214's pin of the Linux eBPF verifier sets a helper's result
range on the caller's register from the helper's contract
(`LXBPFVERC:10194-10197`), a callee's result fact installed at the caller;
FD-195's Liquid Types reading records input contravariance as the cost a join
would pay (`CKJLIQ:413`). Queries: `records/findings.md` for "covariant",
"contravariant" and "S-Arrow" returned FD-195 and FD-65's capability
subsumption (Hack, Scala) and no pinned statement of function subtyping.
Owed, unpinned: the standard arrow rule (results covariant, parameters
contravariant), as in Pierce's *Types and Programming Languages* S-Arrow or
WebAssembly's function subtyping.

**Next step.** `E410`'s J result arm (step 3) and step 4a may proceed once
`E346`'s commit 2a lands. Owed to the session, none written here: `E410`'s
SPEC step 3 and §6 read the operand order, gain the operand-order row and its
mutant, and state the closed-only clause in one arm.
