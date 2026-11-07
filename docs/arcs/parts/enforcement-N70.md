---
row: enforcement/N70
arc: enforcement
title: one table of every compiler-known extern's type, checked at load
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-06
---

# enforcement/N70: one table of every compiler-known extern's type, checked at load

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a name the compiler lowers by its spelling loads only at the one type the tree
  fixes for it, and every data type or porttype that type names loads only at the tree's
  declaration. A name cannot gain a lowering without a fixed type. `records/lenses/problems.md`
  PRB-123 (`:1729`) closes.
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], "A capability sits at ENFORCED, or its
  ledger row says why it does not", widened to every class in [[bug-classes]] whose owner names
  this arc. Three such classes wait on it: "FFI and ABI signature disagreement"
  (`docs/definitions/bug-classes.md:87`), "type confusion" (`:468`) and "a pointer forged from
  an integer" (`:469`), with "null deref" (`:52`) naming the same route.
- **Goal:** [[goals/enforcement]], condition 1 (`docs/goals/enforcement.md:27`).
- **Also inside this obligation:** `enforcement/N28` (`docs/arcs/enforcement-arc.md:582`), open
  and unminted since 2026-10-01, "an extern's declared signature is checked against the
  primitive it names". Its subject is the operator and byte-library part of this row. §5 row 1
  disposes it.

## 2. What the tree holds

Measured 2026-11-06 at `f01a20cf`. Code is read at `HEAD` with `git show`, because the working
tree holds `E39` step 4's uncommitted `lib/` edits. Probes are single compiles on the promoted
`bin/chirality-bin`, sha256 `24701a3f…`, over `git archive HEAD` of `bin/`, `lib/` and `prog/`,
blobbed by `chirality_blob_file lib:prog` as Phase 7 does (`tools/test/run-tests.sh:181`).

- **Bank:** [[banks/port]] shard 2, "the extern (the crossing's typed contract)"
  (`docs/banks/port.md:116-135`): "The type is owned in chirality source", CONFORMS for
  elaboration and install. The shard says nothing about checking that source against the
  lowering, and that is the hole: the type is owned by whoever writes the declaration. Shard 3
  (`:137-170`) is the arrow kind, which `E204` checks. The shard's `parse.chiral:659` is stale:
  `handle-extern` sits at `:692-713` at `HEAD`. [[banks/erasure]] holds the lowering side. No
  bank owns a table of fixed types, and none is needed: this row is one shard added to port
  shard 2.

| what exists | where | rung | reached by |
|---|---|---|---|
| a declaration elaborated in the program's `SEnv`, then installed | `handle-extern`, `lib/surface/parse.chiral:692-713`: `parse`, `elab env`, `load-extern` | IMPLEMENTED | every `(extern …)` form, `load-form` `:1316` |
| every `porttype` and `data` installed before any extern | `load-source`, `parse.chiral:1465-1500`, phases 1 and 2 | IMPLEMENTED | every load |
| redeclaration refused, universe checked | `load-extern`, `lib/module/loader.chiral:475-486` | IMPLEMENTED | `handle-extern` |
| a pure spine over a crossing key refused | `load-extern-honest`, `loader.chiral:466-474`, `E204` | ENFORCED | Phase 37, mutant `m1-load-off` (`tools/test/extern-honesty.sh:214-216`) |
| a linear result needs a crossing arrow | `load-extern-linear`, `loader.chiral:487-499`, `E159` | IMPLEMENTED | `load-extern-honest` |
| the sixteen operators, by spelling | `op-parse`, `lib/lowering/tal/erase.chiral:91-108` | IMPLEMENTED | `erase-prim` `:159`, `compile-back.chiral:284` |
| the 24 byte-library keys | `prim2lib-table`, `erase.chiral:112-143` | IMPLEMENTED | `erase-prim` `:171`, `compile-back.chiral:286`, `E204`'s `pure-lib-offender` (`compile-emit.chiral:350`) |
| the 44 crossing keys | `crossing-wraps`, `lib/lowering/tal/crossing-wraps.chiral:13-58`, a prelude-only leaf | IMPLEMENTED | `erase.chiral:23`, `:220`; `loader.chiral:15`, `:472`; `sys-linkage.chiral:24`, `:93`; `compile-emit.chiral:227`, `:264`, `:358` |
| the one check on any of it: an operand count | `erase-prim`, `erase.chiral:157-173`, operators and `bget`, `blen`, `str-len` | IMPLEMENTED | erase only |
| type equality over quantity, row and refinement | `conv` and `conv-struct`, `lib/typing/kernel.chiral:758-791`; quantity `:770`, row `:771-773`, refinement `:790-791` | ENFORCED | every check |
| the data a program declares | `sig-data`, `kernel.chiral:411`; `DataDecl`, `lib/surface/data.chiral:32-34`, field types as `Term`; the linear registry `ldatas`, `kernel.chiral:239`, `:248` | IMPLEMENTED | the loader |
| a value as the refusal, with evidence | `Reason`, `lib/typing/diag.chiral:123-`, `r-mismatch` `:127`; `Judg` all nullary, `:99-113` | ENFORCED | every load error |
| one name's type fixed at load, for `seal` | `E258`'s `seal-fixed-ty`, `seal-unit-ok?`, `load-extern-seal`, `jg-seal-type`, `jg-seal-unit`, `docs/elements/specs/E258-sandboxed-seal-SPEC.md:150-178`; refusals D1 to D3 and U at `:270-283` | DESIGNED (SPEC audited, `d404882b`) | nothing yet |
| each buffer operation's type and each carrier's emptiness fixed at load | `docs/arcs/parts/memory-discipline-M8.md:362-364`, question 10 at `:422` | DESIGNED | nothing; `E259`'s SPEC is an unwritten stub |
| the shape, chosen | `docs/arcs/parts/memory-discipline-M2.md` §8.2, T1 at `:426`, stated at `:431-462`, T2 to T4 refused at `:427-429` | DESIGNED | this row |

**The hole, re-read.** Q1 to Q4 (`memory-discipline-M2.md:394-397`) were run on this same
binary on 2026-11-06 and are not re-run. Added here:

| # | root | read |
|---|---|---|
| P1 | `prog/samples/e123_porttype_carrier.prog` at `HEAD` | compiles, exit 42 |
| P2 | the same subject at the fixed types: local `(porttype Fd)`, `open-rw (=> Bytes I64)`, `adopt-fd (=> I64 Fd)`, `fd-close (=> (1 f Fd) Unit)`, a def `(=> Bytes Fd)` and `use-cap (=> (1 f Fd) I64)` | compiles, exit 42 |
| P3 | `prog/samples/shilpa-probe.prog` | compiles |
| P4 | no lib import of `runtime/proc`; the root's own `(data Reap () (reap (pid I64) (code I64)))` and unrefined `ExitStatus`, `wait` at its fixed text, `(wait (reap -1 0))` | **compiles, runs, reads `exited 0`, exit 0.** `wait4` got pid -1, "any child", and the decode reported an exit for a child that never existed |
| P4b | the same call with `(import "runtime/proc")` | refused, `load: cannot prove refinement` |
| P5 | `(extern poll (=> I64 I64))`, `(poll 5)` | compiles, runs, exit 0. `poll` is a live crossing key no file declares |
| P6 | no prelude; `(data Bool () (false) (true))`, `=i` at its fixed type | reads right both ways (7, then 9). With `(no) (yes)` emit refuses: `no emitted label for entry compile-main`. A forged `Bool` is loud or harmless today |
| P7 | a root's own `(data Pool ((n I64)))` with no `porttype`, the pool crossings at their fixed texts, a double close | refused, `load: linear binder usage mismatch`; the `porttype` control refuses with the let-at-omega text. This probe does not show the linear bit load-bearing |
| P8 | P3 and `prog/samples/self-extend-probe.prog` with `lib/runtime/proc.chiral`'s three refinements written into `prog/shilpa/turn.chiral:33-46` (scratch copy) | both compile |

**The census, by script over `git ls-tree HEAD`.** 84 distinct keys: 16 + 24 + 44. Declarations
of a key across `lib/`, `prog/` and `tools/test/samples/`: four names at two types, as
`memory-discipline-M2.md:414-420` found (`print`, `exit`, `open-rw`, `close`), and `poll`
declared nowhere. Inline roots in `tools/test/*.sh` and `prog/gate-*.chiral`: two at another
type, Phase 37's L2 `put` and L3 `read` (`extern-honesty.sh:105`, `:108`), each a pure spine.
The data and porttypes the 83 declared types name, closed under fields: 23, of which `Bool`,
`Unit`, `Cover`, `Pix` in the prelude, `Fd`, `Sock`, `LSock`, `Pool` and nine results in
`lib/ports/`, `SpawnRes`, `Child`, `Reap`, `SpawnErr`, `ExitStatus`, `RunEnd` in
`lib/runtime/proc.chiral`, and `Backend`, `BePeekR` in `prog/prapanca/backend.chiral`. Two have
a second text: `Reap` and `ExitStatus` in `prog/shilpa/turn.chiral:33-46`, which drop all three
refinements of `lib/runtime/proc.chiral:36-56`. Its comment says it redeclares because
`tools-fs.chiral` and `proc.chiral` both define `nul-byte`, and claims "the native layout
matches"; the layout does, the refinements do not, and P4 is what that costs. The compiler's
own closure, `prog/compiler.prog`'s 61 modules, declares 75 of the 84.

**Prior art.** No `FD` row covers it: `records/findings.md` greps for `rustc_intrinsic`,
`check_intrinsic`, `primop`, `wired-in`, `lang item` and `%identity` return nothing. Read
2026-11-06 at commit-addressed sources, hashed in this run's scratch, **not yet pinned in the
tree**:

- Rust, `compiler/rustc_hir_analysis/src/check/intrinsic.rs` at `rust-lang/rust`
  `4282da708a1110147b1152801c3118b875b7f1b6`, sha256 `e20d4981…3182816`, 758 lines.
  `check_intrinsic_type` (`:218-758`) matches the intrinsic's name to a fixed signature built
  in the compiler, and `equate_intrinsic_type` (`:14-58`) checks the generic counts, then the
  library's declared signature against it. A name with no arm is refused (`:750-751`,
  `UnrecognizedIntrinsicFunction`). The other direction is a comment, "Remember to add all
  intrinsics here, in `compiler/rustc_codegen_llvm/src/intrinsic.rs`, and in
  `library/core/src/intrinsics.rs`" (`:216-217`): codegen gaining an intrinsic with no arm is
  checked by nothing. Named types reach the table through lang items
  (`require_lang_item`, `:241`, `:306`), a designated declaration, and their layout is not
  compared. That is T1 with totality one way and no data pin.
- OCaml, `stdlib/obj.ml` at `ocaml/ocaml` `a3641b787c810f3ea63f2e6a8dc2dc4f4b9ee2b2`, sha256
  `a4ba605c…7ba7552`: `external magic : 'a -> 'b = "%identity"` (`:24`), beside `repr` and
  `obj` (`:22-23`). A `%` primitive's declared type is checked against nothing, so the
  library's own text is the cast. That is today's tree.
- GHC, `compiler/GHC/Builtin/primops.txt.pp` at `ghc/ghc`
  `20334e1d1fe9ffc646bf521af232f8558ce3305d`, sha256 `75826b5d…a7c770`. Note [GHC.Prim]
  (`:21-80`): primitives "cannot be defined in source Haskell", one file lists every primop
  with its type, and `genprimopcode` generates the `PrimOp` sum and every property from it, the
  code generator matching on that sum. One source carries the type and the lowering, so
  totality is structural. That is T2 for the declaration and §4's shape B for totality.

The three, the hashes and the line spans are owed as one `research` row with `xlat pin`, which
this run cannot write. §5 row 9.

## 3. The delta

M2 §8.2 chose T1 and stated it. What is missing once §2 is subtracted:

1. **The rows.** 83 declarations as surface text (84 keys less `poll`), and 23 data or
   porttype declarations. None exists: every type today lives only in the declaring module.
2. **The comparison at load.** Elaborate the row in the program's `SEnv` when a declaration of
   its name arrives, compare by `conv`, and compare each named type's `DataDecl` and linear bit
   with the row's. `load-extern` compares nothing today, and no `DataDecl` equality exists in
   `lib/`.
3. **Totality.** A lowering read from a row, so a key cannot exist without a type. Today the
   three key lists are independent, and `poll` (P5) is a key nobody types.
4. **A refusal that carries the row's text.** `Judg` arms are nullary, so 84 texts need a
   `Reason` arm.
5. **The census repairs.** Three of the 108 `compile-main` files under `lib/` and `prog/`
   refuse under the table: `e123_porttype_carrier.prog` by type, and `shilpa-probe.prog` and
   `self-extend-probe.prog` by the pin through `prog/shilpa/turn.chiral`.
6. **The folds.** `E258`'s seal check becomes one row whichever builds first, `E259` and `E82`
   add rows, `N28` resolves into this row.
7. **The gate.** None reads any of it.

**Verdict:** a real delta.

## 4. The shapes

T1 against T2, T3 and T4 is settled (`memory-discipline-M2.md:426-429`), and so are surface
text over a `Term` literal (`:433-438`) and one type per name (`:446-448`). Two forks remain
open, and three more the tree settles.

### Fork 1: totality

#### Shape A: three lists kept, and a gate that compares them
- **Form:** a new leaf of rows `(name, text)`. `op-parse`, `prim2lib-table` and
  `crossing-wraps` stay. A native judge imports all four and checks each key has a row and each
  row a key.
- **Costs:** about 20 lines fewer in `lib/`. `op-parse` is a function, so its keys cannot be
  enumerated: the judge needs a fourth list of the sixteen, a copy kept in step by hand, which
  is Rust's comment at `intrinsic.rs:216-217` with a test beside it.
- **Forbids:** nothing at build. A key added without a row compiles, loads, and lowers at any
  declared type until the gate runs.

#### Shape B: one list carries the type and the lowering
- **Form:** each row is `(name, text, family)`, the family one of `op`, `lib <target>`,
  `cross <wrap>`, and `pass` for a name a front pass rewrites (`seal`, `scope`). `crossing-wraps`
  and `prim2lib-table` keep their names as projections of the list, so their six consumers,
  `sys-linkage`'s derivation (`sys-linkage.chiral:93`) and `E204`'s emit check
  (`compile-emit.chiral:350`) read the same values. `erase-prim` routes a name only through its
  row: `op` to `op-parse`, `lib` to its target, the three inline arms kept for rows already in
  the list. The import graph admits it: `crossing-wraps.chiral` is a prelude-only leaf the
  erase image, the loader and `sys-linkage` already import (`:5-6`, `erase.chiral:23`,
  `loader.chiral:15`, `sys-linkage.chiral:24`), so a second leaf beside it is visible to all
  of them.
- **Costs:** about 80 lines of the two lists move into the leaf. Two gate anchors quote list
  text and move with it: Phase 37's E2 poison (`extern-honesty.sh:155-158`) and `span-over.sh`
  M3 (`:586-587`). `compile-back.chiral:277-290`'s lowerable test reads the rows.
- **Forbids:** a lowering by spelling without a row. A key is a row, and a row's constructor
  takes its text. Wanted: it is what "a name cannot gain a lowering without a type" means.

### Fork 2: where the comparison sits

#### Shape C: all of it in `handle-extern`
- **Form:** `handle-extern` (`parse.chiral:692-713`) holds the `SEnv` and the reader, so it
  elaborates the row, compares, and pins the data before calling `load-extern`.
- **Costs:** the parser grows a type judgment. `load-extern`'s two checks, `E204` and `E159`,
  stay in the loader with the third outside it.
- **Forbids:** nothing more than D.

#### Shape D: elaborate in `handle-extern`, judge in `load-extern`
- **Form:** `handle-extern` looks the name up; for a row it reads, parses and elaborates the
  row's text and each named type's text in its own `env`, the same `parse` and `elab` calls it
  makes on the program's text (`:702-706`), and hands `load-extern` the row's `Core` and
  `DataDecl`s. `load-extern` converts and judges. A name with no row passes as today.
- **Costs:** `load-extern` takes one more argument, `(Maybe Fixed)`. A row whose text names a
  type the program never declared fails to elaborate, and that failure is the row's refusal.
- **Forbids:** a second seat for an extern judgment. `E204`, `E159`, `E258` and the table sit
  in one function, as `E258`'s SPEC already places its own (`E258-sandboxed-seal-SPEC.md:168-174`).

### Settled by the tree

- **The refusal is a `Reason` arm.** A row's text varies by row, and every `Judg` arm is
  nullary (`diag.chiral:99-113`). `E157`'s rule is that a refusal carries a value
  (`loader.chiral:14`). So `(r-fixed-type (what Subject) (row Str))` renders
  `"<name> must be declared at its fixed type, <row>: <name>"`, and
  `(r-fixed-data (what Subject) (dname Str) (row Str))` renders
  `"<name>'s <dname> must be declared as <row>: <name>"`. For `seal` the first is
  `jg-seal-type`'s text exactly (`E258-sandboxed-seal-SPEC.md:176-178`), so D1 to D3 read the
  same.
- **Honesty first, then the table.** `conv` compares the arrow's row (`kernel.chiral:771-773`),
  so a table run first would refuse Phase 37's L2 and L3 (`extern-honesty.sh:105`, `:108`) with
  its own text. `load-extern-honest`'s pure-crossing refusal (`loader.chiral:472-474`) runs
  first, the table after it, then `load-extern-linear`. That is M2's seat
  (`memory-discipline-M2.md:460-461`, "before `load-extern-linear`"), placed inside the honest
  path. `seal` is no crossing key, so for it the two orders agree.
- **The pin is equality.** `Reap` is consumed by `wait` and produced inside `SpawnRes`, so a
  data type sits on both sides of the membrane, and P4 shows a weaker argument type reaching
  the crossing as a false exit. One rule, `DataDecl` equal and the linear bit equal, with field
  types compared by `conv` under the parameters. The linear bit is what tells `E259`'s `Buf`,
  unrestricted data with no constructor, from `Pool`, a porttype with no constructor; their
  `DataDecl`s are the same shape.

## 5. The call

- **Chosen:** Shape B with Shape D. B because it is the only form where the key and the type
  cannot part: GHC's one source (`primops.txt.pp:46-75`), against Rust's hand-kept comment
  (`intrinsic.rs:216-217`), and the leaf is already where the tree keeps the one list both
  images can see (`crossing-wraps.chiral:5-6`). D because `load-extern` is the one extern seat
  and `E258` is already specced there.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | `N28` against this row | RESOLVED: one element for both | `N28`'s obligation (`docs/arcs/enforcement-arc.md:582`) is this row's for the operator and byte-library families, with no other effect, cost or tier, so a split is spurious (`docs/definitions/splitting-law.md:19-24`). The mint writes the same `E#` into both cells, so `bug-classes.md:87`, `:468` and `:469`, which name `N28`, resolve with no edit. `N28`'s measured `(extern str-len (-> I64 I64))` becomes a gate row |
| 2 | `e123_porttype_carrier.prog` | RESOLVED: rewritten at the fixed names; its two lines become refusal rows | its header names the subject, a porttype as a def's argument and result peeling (`:3-11`), and gives the re-typing's reason as "zero dependency on E107" (`:13-17`). `E107`'s `fd-close` is committed (`lib/ports/fd.port:22`) and `adopt-fd` is a key (`erase.chiral:120`), so P2 keeps the subject at exit 42. The two original declarations are gate rows Q5 and Q6 |
| 3 | `prog/shilpa/turn.chiral`'s `Reap` and `ExitStatus` | RESOLVED: the three refinements written in | P4 is the hazard and P8 the repair. The `nul-byte` collision stays as its comment states, since resolving it is not this row's. The build edits `:33-46` |
| 4 | `poll`, a crossing key no file declares | RESOLVED: cut | P5. A row needs a declaration some module owns, and none does; `nb-poll` (`lib/ports/sock.port:74`) is the declared name for the same wrapper (`crossing-wraps.chiral:23-24`). `sys-bindings` keeps `nb-sys-poll` through `nb-poll` |
| 5 | `E258`'s check, whichever builds first | RESOLVED | **`E258` first:** this build deletes `seal-fixed-ty`, `seal-unit-ok?`, `load-extern-seal` and the two `Judg` arms with their messages, adds `seal`'s row at family `pass` with the text `jg-seal-type` reads, and `Unit` is already pinned through `print` and the rest. D1 to D3 read the same; Phase 60's U row re-pins to `r-fixed-data`'s text in the same commit; `arity.sh`'s `Judg` count drops by two. **This row first:** `E258`'s loader step becomes one row, and its SPEC takes a `revisit` with this build as trigger, D1 to D3 unchanged and U at the pin's text. `E258`'s own check is whole for `seal` and no stand-in (`memory-discipline-M2.md:489-490`), so neither order waits |
| 6 | `E259`'s operations and carriers | RESOLVED: rows, ordered after this build | its SPEC is an unwritten stub, so its fixed types land as rows at the family its lowering takes, and each carrier as a pin row with no constructor and the linear bit clear. M8 question 10's own check (`memory-discipline-M8.md:422`) is then the pin, and it fires at the extern, so `tools/test/samples/_wip/flag1.prog:4` stays legal. Should `E259` build first, it folds as `E258` does |
| 7 | `E82`'s `scope` | RESOLVED | one row at family `pass`, added by `E82`; `E82` owes no loader check (`memory-discipline-M2.md:497`) |
| 8 | Retyping a fixed name later | RESOLVED, as a limit | 75 of the 84 are declared in the compiler's own closure, so the running compiler checks a new declaration against its old row and refuses it at `C1`. A fixed type changes by a new name with its own row and lowering, migrated, then the old one retired, across two promotions. No flag turns the check off. `N29` retypes `print`, `put` and `trace` (`docs/arcs/enforcement-arc.md:583`) and meets this; `N47` moves the prelude's declarations without retyping them (`:601`) and does not |
| 9 | The prior art's pins | DEFERRED, owed research | §2's three sources at the commits and hashes given, one `research` row and `xlat pin`, before this design's audit accepts it (`.planning/protocol/workflow.md:47-49`) |
| 10 | Field names in the pin | RESOLVED: compared | the simplest equality, and every tracked copy but `turn.chiral`'s agrees in text. The SPEC may relax it to position if a root needs it, and none does |

Every question resolves from a settled document, a measurement, or a row that exists. No call
goes to the author; M2's question 25 left the author a veto on the owner
(`memory-discipline-M2.md:497`), and this row is that owner.

## 6. The mint packet

- **Elements:** one, covering `N70` and `N28`. The rows, the comparison, the pin and the
  totality constrain each other: a row is a key, and its text is what the comparison reads.
- **Band:** `UNASSIGNED`. The arc's `E184-E189` is spent; an arc with no band takes the next
  free number tree-wide (`docs/decisions/decision-lane-split.md:60`, `:76`). `E260-E263` are
  held for text-tools (`:82`), so `E264` at this writing.
- **Catalog row:**
  `| E<NN> | **One table of every compiler-known extern's type, fixed at load**: each name the lowering routes by spelling is one row of a prelude-only leaf, its declaration as surface text and its lowering family, so a key cannot exist without a type; a declaration of a row's name is elaborated beside the row in the program's scope and compared by conv, and each data type or porttype the row names is pinned to the tree's declaration and linear bit; refused by a Reason that carries the row's text, after E204's pure-crossing refusal | law | Rust check_intrinsic_type; GHC primops.txt.pp; OCaml %identity (FD owed) | shape | requirement 1 of the enforcement arc; PRB-123; the FFI, type-confusion and forged-pointer classes of bug-classes; N28 | SH |`
- **Ledger row:**
  `| E<NN> | extern-table | design | **A compiler-known name loads only at its fixed type.** One leaf of rows, the lowering read from them, the comparison and the data pin in load-extern. Check: a native gate, the judge prog/gate-known-extern.chiral and its front end tools/test/known-extern.sh, with Q1 to Q4 of memory-discipline-M2 §8.2, N28's str-len, e123's two lines, one false declaration per family, a forged BePeekR, an unrefined Reap, a porttype declared as data, a data type with a constructor where the row has none, controls for every family at its fixed text with other binder names, Phase 37's L rows reading E204's text, and the totality read off the leaf; mutants dropping the conv, the pin, the linear bit, one row, and swapping the order with E204; BUILD RULE C1 == C2 | enforcement/N70, enforcement/N28, PRB-123 | SH |`
- **Size:** about 250 lines added and 80 moved in `lib/`, across the new leaf (83 rows of about
  one line and 23 of one to three, from §2's census), `crossing-wraps.chiral` and `erase.chiral`
  (the two lists become projections), `compile-back.chiral`, `parse.chiral` (about 35),
  `loader.chiral` (about 45, the `DataDecl` equality among them) and `diag.chiral` (about 12).
  `prog/`: `e123_porttype_carrier.prog` and `shilpa/turn.chiral`, about 9 lines. The gate:
  about 250 for the judge, 110 for the front end and 170 over about 28 samples, on `E258`'s
  measured shape (`E258-sandboxed-seal-SPEC.md:182-188`), plus one `run-tests.sh` line at the
  next free phase (62 at this writing: `E257` claims 59, `E258` 60, `E259`'s stub 60 and 61),
  `arity.sh`'s `Reason` count, and the two anchors of Fork 1. If `E258` is built first, about
  40 more lines leave `lib/`. Compiler source, so the build rule holds, and the fixpoint itself
  checks the 75 rows the compiler declares.
- **Order:** ahead of `E82`'s build. `E258` and `E259` in either order, §5 rows 5 and 6.
- **Roster:** `pack.py --start` moved `N70`'s state from `open` to `designed`
  (`docs/arcs/enforcement-arc.md:624`). The mint writes the `E#` into `N70` and `N28`.
- **Related:** [[arcs/parts/memory-discipline-M2]] §8, [[arcs/parts/memory-discipline-M8]],
  `E204`, `E258`, `E259`, `E82`, [[banks/port]].
