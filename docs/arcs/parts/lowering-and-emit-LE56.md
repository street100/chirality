---
row: lowering-and-emit/LE56
arc: lowering-and-emit
title: a user surface for checked lower-level blocks, the block grain of `records/author-calls.md:769`, whose first blocks are the hand-written functions in `lib/lowering/tal/sys.chiral`, `bytes.chiral` and `sys-linkage.chiral`, typed and checked on one route with a program's own
kind: primitive
origin: new
req: 4
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE56: a user surface for checked lower-level blocks

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `70bf387f`, 2026-11-18, with no `lib/` edit in the working
tree (`git status --short lib/` empty). Paths are cited as they stand, under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and renames
`TalTy` to `LowerTy` and `TalSig` to `LowerSig`
(`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:418-419`).
The level is chirality lower (`records/author-calls.md:782`). This run wrote
this file alone: the roster row's `state` still reads `open`, since
`pack.py --start` writes the arc file and the dispatch named one file.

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
  it is untyped (§2); and the lowering connector "preserves the type, checked
  down to tal", whose named failure is "an untyped bottom above tal"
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

Counted 2026-11-18 by `grep -o '(<form> '` per file, comments included.

| file | functions | instructions written | sys face | constructor literals | where linked |
|---|---|---|---|---|---|
| `sys.chiral` (2,942 L) | 106, listed in `sys-lib` (`:2907`) | 742 `ti-const`, 280 `ti-prim`, 471 `ti-call`, 81 `ti-bnew`, 13 `ti-bget`, 35 `ti-bput`, 19 `ti-blen` | 50 `ti-sys`, 47 `ti-bptr` | 67 `ti-cona`, 151 `ti-tcase` | `link-lib` (`sys-linkage.chiral:111-112`), whole into every image |
| `bytes.chiral` (1,004 L) | 30 in `native-lib` (`:804`), 16 in `buf-lib` (`:999`) | 117 `ti-const`, 225 `ti-prim`, 46 `ti-call`, 21 `ti-bnew`, 38 `ti-bget`, 26 `ti-bput`, 16 `ti-blen`, 2 `ti-sget`, 4 `ti-sput` | none | 5 `ti-con`, 1 `ti-cona`, 20 `ti-tcase` | `native-lib` whole; `buf-lib` on use (`compile-emit.chiral:441`) |
| `sys-linkage.chiral` (125 L) | 4 wrappers `wrap-put`, `wrap-print`, `wrap-trace`, `wrap-halt` (`:29-78`), and `cw-entry-fn`, which builds one forwarding entry per crossing at emit (`:104-106`) | 11 `ti-const`, 8 `ti-call`, 2 `ti-bnew`, 2 `ti-bput` | none | none | `link-lib` |

- **The forms are untyped.** `TIFn` is `(ti-fn name nparams nregs code)`
  (`ir.chiral:54-55`): no parameter type, no result type, no register type.
  The typed form is `TFn` with typed parameters and results and a type on every
  value-defining instruction (`ssa.chiral:22-43`); no `lib/` file builds a
  `tfn` by hand (`docs/arcs/parts/lowering-and-emit-LE51.md:74`).
- **The typed form lacks the sys face.** Its `Instr` has ten forms and no
  syscall or payload address (`ssa.chiral:27-37`); `check.chiral:11-13` says
  the sys and `bptr` rules are "OMITTED here".
- **The calls are closed.** Every `ti-call` in the three files names one of the
  156 hand functions (the 471, 46 and 8 callees against the 156 `ti-fn` names,
  `comm -13` empty, 2026-11-18). No hand function calls lowered code.
- **Registers are reused.** `LE59`'s census: twelve of the 152 in `sys.chiral`
  and `bytes.chiral` redefine a register, 164 sites (`sys-lib` 9 functions, 74
  sites; `native-lib` 3, 90; `buf-lib` none,
  `docs/arcs/parts/lowering-and-emit-LE59.md:84-99`), and four of them would
  change a register's type (`nb-sys-winsz`, `nb-sys-tcgets`, `nb-sys-ptsno`,
  register 7 at `sys.chiral:514`, `:536`, `:771`; `nb-argv-fill`, register 12
  at `:1320`, `:1323`). `LE59` closed on its DESIGN audit: the checker's walk
  is sound under redefinition and nothing reads one type per register
  (`docs/arcs/lowering-and-emit-arc.md:700`).
- **A raw address is passed as a cell.** The arena routines read and write a
  raw 8-byte slot by handing it to `nb-get-u64` and `nb-put-u64` with offset
  `-8`, so the cell routine's payload skip lands on the slot
  (`sys.chiral:155-158`, `:179-182`). The pool does the same with an `mmap`
  base: "the raw mmap region at `base` is addressed by passing `base - 8` as
  the cell" (`:1163-1166`), at `nb-pool-write` (`:1251`), `nb-pool-read`
  (`:1263`, `(op-sub) 4 12`) and `nb-pool-zero` (`:1265-1266`, `:1295`). An
  integer becomes a cell pointer at five functions.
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
| a pure prim lowered to a library call | 38 rows to 26 functions, `nb-id` alone the target of 12 (`str->bytes`, `bytes->str`, `adopt-fd`, `backend-open`, `be-base`, three seal exits) | `erase.chiral:157-202` | the upper name's type by `E262` once built (`enforcement/N70`, `docs/arcs/enforcement-arc.md:624`); the routine's side by nothing |
| an effectful crossing routed to a wrapper | 44 rows to 40 functions | `crossing-wraps.chiral:22-` | as above; the entry `cw-entry-fn` forwards `k` registers with no type (`sys-linkage.chiral:104-106`) |
| a call from inside the emitter's own encodings | `nb-arena-grow` (`x64/mach.chiral:566`), `nb-heap-allocated` (`:580`) | `x64/mach.chiral:552-588` | by fixed bytes at `conv-own`'s positions (`docs/arcs/parts/lowering-and-emit-LE54.md:396`) |
| a program's own block | none: a program cannot hand lower-level code to the compiler | | |

The wrappers return what their crossing returned where the upper name's type
says otherwise: `wrap-put` returns the byte count and "the seam discards it
and yields the declared Unit" (`sys-linkage.chiral:27-28`).

### What judges hand code today

Five structural judges run on every compile over the erased image and none
reads a type (`docs/arcs/parts/lowering-and-emit-LE51.md:98-111`): `E204`'s
`pure-lib-offender` (`compile-emit.chiral:442`), `E76`'s `ck-tiprog` keyed by
the function's name, default-deny by absence (`:445`, `sys-check.chiral:24-38`),
H8's `manifest-offender` (`:448`), `first-dup-go` (`:451`) and `E263`'s
`arity-offender` (`:454`). The typed checker `ck-fn` (`check.chiral:346`) is
off the shipping path by PRB-70; its call site over lowered output is
`enforcement/N8`'s (`docs/arcs/enforcement-arc.md:562`), and `LE51` places
the check of hand-written blocks on this row
(`docs/arcs/parts/lowering-and-emit-LE51.md:196-203`).

### The surface today

- **No program route.** The three hand lists are constants inside the
  compiler, appended at emit
  (`compile-emit.chiral:441`). Nothing a program writes reaches that list.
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
  allocator declines any def that is not single-assignment
  (`docs/arcs/parts/emitted-speed-X19.md:539-542`).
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
- **The value grain.** `LE55`, designed beside this run, defers "Hand-written
  lower-level blocks holding secrets" here: "a block names its registers; its
  labelled registers meet V2 to V5 through the same walk"
  (`docs/arcs/parts/lowering-and-emit-LE55.md:409`).

### The cost of delivering a library as source

Measured 2026-11-18 under `tools/contain/contain.sh -m 1024 -t 900`:
`prog/samples/e126_socketpair_drain.prog`, a socket program, resolves to a
706-line, 33,360 B blob and compiles in 190, 205 and 230 ms at a 17 MB peak,
to a 74,104 B ELF that carries `native-lib` and `link-lib` whole.
`sys.chiral` and `bytes.chiral` are 3,946 lines and 182,958 B of source.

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
2. **156 functions and one entry generator are untyped**, with literal tags,
   twelve register reuses, five functions laundering an integer into a cell,
   and one path terminated by the caller.
3. **Nothing checks the join.** 38 prim rows, 44 crossing rows and two encoder
   calls bind an upper name to a routine whose register shape no judge
   compares with the name's type; at least one wrapper returns another type
   than its name declares.
4. **A program has no route.** No form, no admission rule, no altitude
   reading, no way for a program's block to reach the image.
5. **No block names a register.** `LE54`'s question 7 waits here.
6. **Hand code sits off the allocator** by origin, which `:776` excludes as
   convenience once the register reuse that justified it is gone.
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
- **Form:** `(data LowerBlock () (lower-block (fn TFn) (conv BConv)))` beside
  `TFn` in `ssa.chiral`. A top-level `def` at `LowerBlock` is a block. Its
  body must be a closed literal tree of the lower level's constructors
  (integers, strings, `cons`, `nil`, `some`, `none`, `pair`, and the
  constructors of `ssa.chiral`), which the front half reads off the def's term
  into a `TFn` value: no variable, call, `let`, `lam` or reference to another
  def, so the block is its text. The def still type-checks as an ordinary upper
  def. Every hand def in `sys.chiral` and `bytes.chiral` is already such a tree
  at type `TIFn` (`grep -c '(let \|(lam '` reads 0 in `sys.chiral`; the 18 in
  `bytes.chiral` sit in six upper helpers at `:575-627`, none at `TIFn`).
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
- **Costs:** about 3,946 lines of source, more once typed, added to every
  blob, against e126's 706 lines at 190 to 230 ms (§2).
- **Forbids:** nothing; a library edit reaches every program at its next
  compile.

#### Shape D2: as checked data inside the compiler
- **Form:** the library stays three constants of the compiler, now lists of
  `LowerBlock`. They are checked where the compiler is built: the compiler's
  own closure holds the library modules, so its self-compile admits each block
  through the program route, every rule of §5a included. At a program's
  compile the constants are erased and appended as today.
- **Costs:** an erase of 156 small functions per compile, about 5 ms by
  scaling the 70 ms the second erase of 1,990 functions costs
  (`docs/arcs/lowering-and-emit-arc.md` G7, `compile-back.chiral:184-193`).
- **Forbids:** a library block reaching an image unchecked: the constants are
  built from the same text the self-compile admitted.

The tree settles neither fork: `LE54` leaves a block's declaration to this row
(`docs/arcs/parts/lowering-and-emit-LE54.md:410`) and no form names a
program route.

## 5. The call

- **Chosen:** Shape A with Shape D2. Shape A reads the block's text into the
  form the checker already walks, with no second notation, and its literal-tree
  rule makes a block exactly what it says. Shape D2 checks the library once,
  where it is built, on the same route a program's blocks take, and keeps every
  compile the cost it pays today. Shape B's notation constrains nothing the
  checker reads (`PRINCIPLES.md` §6) and belongs above upper; Shape D has no
  consumer.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where a block is written | RESOLVED: Shape A | above |
| 2 | How the library reaches an image | RESOLVED: Shape D2 | above; at the self-compile, a block from the closure takes its label and the old binary's appended copy is skipped, so the compiler's library code and its data constants both come from the new text and the build converges at `C1 == C2` once nothing else moves |
| 3 | What "registers named" means at the block grain | RESOLVED: every register declared and typed; the boundary named by the block's convention; fixed operands named by the record of the instruction that fixes them | `:769`'s block grain; Jasmin and regalloc2 name registers at boundaries and fixed operands, the body's registers virtual (§2, prior art); `LE54`'s Shape B forbids a register named in a signature (`docs/arcs/parts/lowering-and-emit-LE54.md:258-259`), so a block names one through a record the image table holds (§5a, B9) |
| 4 | A context switch, a kernel-side syscall entry | DEFERRED(`chirality-machine/CM15`, `CM24`) | each moves `rsp` or runs at ring 0; `rsp` is outside every record's universe (`LE54.md:312-314`, `E301`'s O7) and the privileged class is `CM15`'s. The named boundary of B9 is what `CM15`'s boot and syscall entries declare, so the primitive and its consumer are scheduled as a pair (`docs/decisions/decision-primitive-with-consumer.md`) |
| 5 | Hand code on the allocator | RESOLVED: every block goes to the allocator, the library included | `:776`: no def kind left on slots for convenience. The 2026-08-02 exemption (`rd-packed-cert.md:40-43`) rests on register reuse, which question 6 removes; origin alone is the convenience `:776` names. A block whose certificate is refused falls to `rd-param` with its refusal named and gated, as any lowered def (`emitted-speed-X19.md:286`). This departs from the ratified sentence for typed blocks, and the departure is stated here for the audit to read |
| 6 | Register reuse in the library | RESOLVED: all twelve functions rewritten single-assignment | `E301`'s allocator declines a def that is not (`emitted-speed-X19.md:539-542`), so eight left reusing would stay on slots for convenience. The row's ⚑ names four, from `LE59`'s Shape B, which closed; the checker forces none of the twelve (`docs/arcs/lowering-and-emit-arc.md:700`) and the allocator forces all twelve, 164 sites |
| 7 | Bounds of a block's byte access | RESOLVED: a block holding a byte access, a payload address, a raw address or a syscall is category B, and a `(cat A)` module holding one is refused | `docs/definitions/axis-typeability.md:21-24`: raw pointers and physical memory are B, "named, quarantined holes"; the checker proves types and no index is proven at the lower level. The rule extends `loader.chiral:284-303`'s crossing refusal. A proof of each index at the lower level, which would make such a block A, is owed as a roster row (§6) |
| 8 | Order against `E300` | RESOLVED: `E300` first; this element retires `ti-conn` and `ti-ncase` and keeps `hand-resolve`'s pin reader | PRB-190 is a live hole `E300` closes complete in itself; the typed `i-con` names its constructor (`ssa.chiral:31`) and erase resolves the tag from the declaration (`erase.chiral:50-56`), so once the library is typed the named erased forms have no producer. The library's constructors resolve against `E262`'s pins through `E300`'s `pin-decl` (`E300 SPEC:20-23`), the declarations every program must match |
| 9 | Order against the other specced elements | RESOLVED: after `E330`, `E334`, `E262` and `E300`; either order with `E319`; step 6 after `E301` | `E330` moves every path; `E334` gives the kind B9 sets; one `lib`-touching build at a time. Blocks gain continuations when `E319` lands, being typed SSA |
| 10 | `ck-fn` on the shipping path | RESOLVED: for blocks, this element's call site, at admission; for lowered output, `enforcement/N8`'s | `LE51.md:196-203`. `check.chiral` joins the compiler's closure with whichever lands first; its eleven `tck-` names already admit it (`check.chiral:20-35`) |
| 11 | Secrets in a block | RESOLVED: by construction | a block register's type carries the label bit `E301` reads (`emitted-speed-X19.md` §5 row 12); erasure puts it in the block's labelled set, and `LE55`'s V2 to V5 run in the same walk. A labelled argument into an unlabelled block parameter is `LE55`'s `rf-param` |
| 12 | The typed crossing instruction | DEFERRED(`chirality-machine/CM7`) | `i-sys` here is the syscall inside a registered block; `CM7`'s crossing form, spending a capability register, erases to a call of such a block or to `ti-sys` |
| 13 | Each syscall argument's width | DEFERRED(`syscall-custody/SC8`) | the width joins the shape column §5a adds to each registry row; whichever lands second extends the row format |
| 14 | A buffer the kernel writes, at the upper seat | DEFERRED(`memory-discipline/M16`) | the block side is B4's out-cell kind |
| 15 | Linear handles inside a block | DEFERRED(`chirality-machine/CM10`) | the lower level carries no usage tag; a block's handle use rests on review, which its category B states |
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
  address and stores the sum (`sys.chiral:1316-1319`).
- `Instr` gains `(i-sys dst nr srcs)`, `(i-bptr dst src)`, `(i-rget dst w base
  off)` and `(i-rput w base off val)`, the last two a load and a store at a raw
  address plus an offset at `E259`'s widths (`ssa.chiral:15`), with no length
  word skipped. `TInstr` gains `ti-rget` and `ti-rput`; `ti-sys` and `ti-bptr`
  exist (`ir.chiral:38-39`). The encoder's arms are `ti-sget`'s and `ti-sput`'s
  less the eight-byte skip.
- `BConv := (bc-own) | (bc-named (c Conv))`, the block's boundary, `Conv` being
  `E334`'s record (`LE54.md:296-301`).

**Admission**, run on every block a compile meets, in this order, each refusal
naming the block and the rule:

| rule | checks | holds |
|---|---|---|
| B1 | the def's term is a closed literal tree (Shape A) | the block is its text |
| B2 | the module declares a coordinate at the lower altitude | altitude gains its consumer (`kernel.chiral:111`); a block in a module at another altitude, or with none, is refused |
| B3 | a block holding `i-sys`, `i-bptr`, `i-rget`, `i-rput` or a byte instruction sits in a `(cat B)` or `(cat C)` module | question 7 |
| B4 | each `i-sys` meets its registry row: the block's label registered with that number (`E76`, now at admission as well as emit), and each argument of the row's kind. Kinds: `int`, a `tt-i64`; `cell`, a `tt-addr` whose length argument's register is defined on the path by `i-blen` of the same cell or is that cell's `i-bnew` length; `out-cell`, a `cell` whose cell was made by `i-bnew` in the block; `path`, a `tt-addr` of the cell `nb-cstr` returns, which appends the terminator and refuses an interior zero byte; `raw`, a `tt-raw`. The result is `tt-i64`, or `tt-raw` where the row says so (`mmap`) | an address is never an integer; a length is the cell's own; a path is terminated by a routine |
| B5 | `ck-fn` accepts the block under the image's environment: lowered signatures, block signatures, and the declarations, port types read through `E300`'s pin reader | the block is typed |
| B6 | the label is new to the image, is no compiler-known name (`E262`'s table) and no emitter-called label (`nb-arena-grow`, `nb-heap-allocated`) unless it is the library's block of that name | a program cannot stand in for a library routine |
| B7 | the blocks reachable by calls from an emitter-called label hold no `i-bnew` and no boxed `i-con`, and call no block that does | the allocator is never re-entered from inside itself (Shard 5) |
| B8 | the block is single-assignment, or it is reported as declined beside the allocator's other declines | question 6 |
| B9 | `bc-own` is `cv-own`; `bc-named` is `cv-known`, its record judged well formed by `E334`, entered as the label's row in `E334`'s image table, read by every caller's encoder and by `E301`'s checker; a `bc-named` block whose certificate is refused fails the compile, since only `cv-own` may reach bytes on slots (C6) | a block names its boundary registers, checked through calls |

**The connector**, J, a judge at emit beside `arity-offender`: for every row
binding an upper name `u` of type `T` to a block `b`, that is each
`prim2lib-table` row, each `crossing-wraps` row, the two emitter-called labels
at the signatures their encodings fix, and each `(extern u T)` of a program
whose `u` is a program block's label, the lowered form of `T` by the lowering's
own translation (`term->ntalty`, `compile-front.chiral:90`) equals `b`'s
parameters and results in count and, position by position, under `tal-ty=?`
with `tt-str` and `tt-bytes` one cell (`ir.chiral:16-19`; the meaning is the
upper name's, fixed by `E262`). A mismatch is refused naming `u`, `b`, the
position and both types. Each `cw-entry-fn` entry is built at the crossing's
lowered type and admitted by B5. With `E262` fixing `T` at load, the join is
checked at both ends.

**The library rewritten:** the 156 functions onto `LowerBlock` at their typed
signatures, every literal tag a named constructor, the twelve renumbered
single-assignment, the five laundering functions onto `tt-raw` and the raw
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
| a kernel error code read as a value; one exit code carrying two meanings | 393, 252 | `nb-arena-fail` exits with `-22` from the pool (`sys.chiral:1179`) | errors as values, the errors-as-values arc, as the bank states; the rewrite keeps each code and moves none |
| a value read twice from shared memory | 367 | `pool-create` maps `MAP_SHARED` (`sys.chiral:1200`) | `memory-discipline/M15`, as the bank states |
| a call the effect row did not grant | 862 | `E76` and H8 at emit | gate: B4 at admission, `E76` at emit, H8; a program block holding a syscall needs a registry row, and who widens the registry is `syscall-custody/SC4`'s |
| a routine builds a constructor at the wrong tag or field order | 843 | PRB-190 | construction: a typed `i-con` names its constructor; erase reads the tag from the declaration (question 8) |
| the kernel reads pointers inside a cell it was handed (`execve`'s argument vector, a socket address, a poll array) | 822 | `nb-argv-fill` stores payload addresses into a cell through `nb-put-ptr` (`sys.chiral:1316-1319`) | limit: the kernel reads interior words the type of a byte cell cannot describe; held by the routine's construction, in a `(cat B)` module, and named for `M16`'s mutable cell types |

**Shard 8, a program nobody trusted** (`:142-173`), the classes a block
reaches:

| class | today | held by |
|---|---|---|
| an escape: an unsafe extern, a computed jump, a write to code | no program block exists | construction for the jump: a block calls by label alone, and no form calls through a register (`LE54.md:74`); gate for the extern: J; limit for a write to code: the image is one read-write-execute segment (MD-17), and a block that writes memory is `(cat B)` by B3, visible to `enforcement/N75`'s battery |
| an effect outside the declared row | `E76`, H8 | as the crossing row above |
| a handle leaked or closed twice | linearity is upper's | limit, `(cat B)`; usage tags are `CM10`'s |
| a checker bomb | `ck-fn` is one forward walk | construction: no normalization at the lower level, so the check is linear in the block's text |
| a run that never halts | fuel is upper's | `enforcement/N74` |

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

- **Elements:** one. The forms are drawn from what the 156 functions need
  (§2), the admission rules and the connector read the forms, and the
  library's rewrite is the census that proves the forms suffice; each part
  constrains the others.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **Checked lower-level blocks, the hand library among them**: a def at LowerBlock, a closed literal tree of the lower level's constructors, is a block; admitted on every compile by B1 to B9 (literal text, the lower altitude, category B for any byte, address, raw or syscall form, each syscall argument of its registry row's kind, ck-fn under the image's environment, a label no program may take from the library, no allocation beneath the emitter's arena calls, single assignment, a boundary named by a convention record); a connector judge J compares every upper name bound to a block with the block's signature. TalTy gains tt-addr and tt-raw outside tt-word; Instr gains i-sys, i-bptr, i-rget, i-rput. The 156 hand functions in sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as typed single-assignment blocks, checked at the compiler's self-compile and carried as data, every block on the allocator | primitive | TAL's typed register file (TALTOPLAS); WebAssembly validation at load (WASMVALALG); Jasmin's register naming at boundaries and fixed operands, regalloc2's operand constraints (FD-202); FD-14, FD-175 | PAPER | records/author-calls.md:769's block grain under :776: the lower level was described as typed and authored while every authored function at it was untyped, and the lowering connector's named failure, an untyped bottom, was the hand library. One route, one checker and one connector for the compiler's blocks and a program's. Designed by lowering-and-emit/LE56 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Checked blocks: LowerBlock and BConv in ssa.chiral; tt-addr, tt-raw; i-sys, i-bptr, i-rget, i-rput through erased-nf, reify, ir, emit-core and the x64 encoder; the block reader in the front half; admission B1 to B9 with check.chiral's sys-face rules; the registry rows' argument kinds in target-linux.manifest; connector judge J at emit; sys.chiral, bytes.chiral and sys-linkage.chiral rewritten as typed blocks at (cat B) (alt lower), nb-id at (cat A), nb-cstr added; ti-conn and ti-ncase retired; blocks into E301's allocator and E334's image table | lowering-and-emit/LE56, records/author-calls.md:769, :776, FD-202 | SH |`
- **The gate**, a new phase numbered at SPEC:
  - **Admission rows**, one fixture block each, refused with its rule named:
    a computed term (B1); a block in a module with no coordinate and one at
    `(alt upper)` (B2); a byte instruction and a syscall in `(cat A)` (B3); an
    integer at a `cell` argument, a length from another cell, a caller's cell
    at an `out-cell` argument, an unterminated path, a syscall in an
    unregistered block (B4); an ill-typed block (B5); a program block named
    `nb-sys-write` and one named `str-cat` (B6); an allocating callee beneath
    `nb-arena-grow` (B7); a `bc-named` record with two arguments in one
    register (B9).
  - **Accept rows:** a program block in `(cat A)` adding two integers, called
    through `(extern u (-> I64 I64 I64))`, exits 42; a `(cat B)` program
    block writing through a registered crossing's block, exits 42.
  - **The connector:** a program extern declared `(-> Str I64)` over a block
    taking `tt-i64` refused naming the position; J's census over the
    library's rows printed, zero mismatches, with the count before the rewrite
    recorded.
  - **The library:** all 156 admitted, the count printed; `LE59`'s walker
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
  manifest's argument kinds and their reader 130 with about 50 row edits,
  `E301` and `E334` seats 80, `nb-cstr` 40, retiring `ti-conn` and
  `ti-ncase` 60); the library rewrite replaces 4,071 lines with about 5,000,
  the typed form carrying a type on each of 2,305 `t-seq` instructions
  (`LE51.md:76`) and on every parameter; the gate about 900 (fixtures 400,
  script 300, J's census and the walker 200). Steps in order: the forms and
  their carriers; the reader and admission with fixtures, the library still
  erased; J with its census; the library rewritten, one file per step; the
  library delivered as checked data with the old constants deleted; blocks on
  the allocator and B9's records, after `E301`. Each step touching `lib/` owes
  the BUILD RULE. The basis is §2's counts.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** in this arc, a proof of each index a lower-level byte instruction
  reads or writes, so a block holding one can be category A (question 7, Shard
  6). **(2)** in [[bug-classes]], the two classes of §5b.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51`
  (`E330`), `LE52` (`E319`), `LE54` (`E334`), `LE55`, `LE58`, `LE59`;
  [[arcs/emitted-speed-arc]] `X19` (`E301`), `X23`; [[arcs/enforcement-arc]]
  `N8`, `N70` (`E262`), `N74`, `N75`; [[arcs/chirality-machine-arc]] `CM7`,
  `CM10`, `CM15`, `CM24`; [[arcs/syscall-custody-arc]] `SC4`, `SC8`;
  [[arcs/memory-discipline-arc]] `M15`, `M16`; `records/findings.md` FD-14,
  FD-175, FD-202.

Every `E#` named here is minted. The two owed rows above are new.
