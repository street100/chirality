---
row: enforcement/N70
arc: enforcement
title: one table of every compiler-known extern's type, checked at load
kind: law
origin: new
req: 1
status: draft
updated: 2026-11-07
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

Measured 2026-11-06 at `f01a20cf`, and re-read by the design audit at `3c373a40`, after `E39`
step 4 (`5fb30345`) moved `parse.chiral`, `kernel.chiral`, `diag.chiral` and `loader.chiral`;
the citations below are at `3c373a40`. Code is read at `HEAD` with `git show`. Probes are single
compiles on the promoted `bin/chirality-bin` over `git archive HEAD` of `bin/`, `lib/` and
`prog/`, blobbed by `chirality_blob_file lib:prog` as Phase 7 does (`tools/test/run-tests.sh:181`).
P1 to P8 ran on sha256 `24701a3f…`; the audit re-ran P1, P4 and P5 on the binary `E39` promoted,
sha256 `ee5f9269…`, with the same reads, and added P9.

- **Bank:** [[banks/port]] shard 2, "the extern (the crossing's typed contract)"
  (`docs/banks/port.md:116-135`): "The type is owned in chirality source", CONFORMS for
  elaboration and install. The shard says nothing about checking that source against the
  lowering, and that is the hole: the type is owned by whoever writes the declaration. Shard 3
  (`:137-170`) is the arrow kind, which `E204` checks. The shard's `parse.chiral:659` is stale.
  [[banks/erasure]] holds the lowering side. No
  bank owns a table of fixed types, and none is needed: this row is one shard added to port
  shard 2. (The bank's stale `parse.chiral:659` is at `port.md:82` and `:125`; `handle-extern`
  is at `:745-766` at `3c373a40`.)

| what exists | where | rung | reached by |
|---|---|---|---|
| a declaration elaborated in the program's `SEnv`, then installed | `handle-extern`, `lib/surface/parse.chiral:745-766`: `parse`, `elab env nil (ks-other)`, `load-extern` (`:754-758`) | IMPLEMENTED | every `(extern …)` form, `load-form` `:1369` |
| every `porttype` and `data` installed before any extern | `load-source`, `parse.chiral:1518-1553`, phases 1 and 2 | IMPLEMENTED | every load |
| redeclaration refused, universe checked | `load-extern`, `lib/module/loader.chiral:475-486` | IMPLEMENTED | `handle-extern` |
| a pure spine over a crossing key refused | `load-extern-honest`, `loader.chiral:466-474`, `E204` | ENFORCED | Phase 37, mutant `m1-load-off` (`tools/test/extern-honesty.sh:214-216`) |
| a linear result needs a crossing arrow | `load-extern-linear`, `loader.chiral:487-494`, `E159` | IMPLEMENTED | `load-extern-honest` |
| the sixteen operators, by spelling | `op-parse`, `lib/lowering/tal/erase.chiral:91-108` | IMPLEMENTED | `erase-prim` `:159`, `compile-back.chiral:284` |
| the 24 byte-library keys | `prim2lib-table`, `erase.chiral:112-143` | IMPLEMENTED | `erase-prim` `:171`, `compile-back.chiral:286`, `E204`'s `pure-lib-offender` (`compile-emit.chiral:350`) |
| the 44 crossing keys | `crossing-wraps`, `lib/lowering/tal/crossing-wraps.chiral:13-58`, a prelude-only leaf | IMPLEMENTED | `erase.chiral:23`, `:220`; `loader.chiral:15`, `:472`; `sys-linkage.chiral:24`, `:93`; `compile-emit.chiral:227`, `:264`, `:358` |
| the one check on any of it: an operand count | `erase-prim`, `erase.chiral:157-173`, operators and `bget`, `blen`, `str-len` | IMPLEMENTED | erase only |
| a fifth name-keyed list, of TAL signatures: `+`, `-`, `*`, `/`, `%` at `i64-binop`, for a prim no `Sig` declares | `prim-table`, `lib/lowering/compile-back.chiral:59-64`, joined after the program's externs (`:422`) | IMPLEMENTED | `lower-defs`; `E259` adds its three exits here |
| eight operators and `Bool`'s `true`/`false` read by spelling outside the lowering | the refinement narrowing, `kernel.chiral:1651-1718`; the termination guards, `lib/typing/totality.chiral:106-227`; the constant fold, `lib/lowering/upper/optimize.chiral:62-72` | IMPLEMENTED | every check; the optimizer |
| type equality over quantity, row and refinement | `conv` and `conv-struct`, `lib/typing/kernel.chiral:767-802`; quantity `:779`, row `:780-782`, refinement `:799-801` | ENFORCED | every check |
| the data a program declares | `sig-data`, `kernel.chiral:418`; `DataDecl`, `lib/surface/data.chiral:32-34`, field types as `Term`; the linear registry `ldatas`, `kernel.chiral:239`, `:248` | IMPLEMENTED | the loader |
| a value as the refusal, with evidence | `Reason`, `lib/typing/diag.chiral:124-`, `r-mismatch` `:128`; `Judg` `:99-114`, nullary but for `E39`'s `(jg-kind-not-erased (kind Str))` at `:113`; the rule, one `Reason` per evidence shape and `r-judged` for a judgment whose only evidence is its subject, `:12-18` | ENFORCED | every load error |
| one name's type fixed at load, for `seal` | `E258`'s `seal-fixed-ty`, `seal-unit-ok?`, `load-extern-seal`, `jg-seal-type`, `jg-seal-unit`, `docs/elements/specs/E258-sandboxed-seal-SPEC.md:150-178`; refusals D1 to D3 and U at `:270-283` | DESIGNED (SPEC audited, `d404882b`) | nothing yet |
| each buffer operation's type and each carrier's emptiness fixed at load | `docs/arcs/parts/memory-discipline-M8.md:362-364`, question 10 at `:422`; `E259`'s SPEC, `docs/elements/specs/E259-region-indexed-buffer-SPEC.md`: 23 externs and five carriers with no constructor (`:136-148`), `buf-fixed-ty`'s 23 `Term` literals and `load-extern-buf` (`:223-232`), `jg-buf-type`, `jg-buf-ctor`, `jg-buf-unit` (`:233-237`), and three exit prims `"seal-arr exit"`, `"seal-bytes exit"`, `"seal-harr exit"` in `prim-table` and `prim2lib-table`, whose space keeps them out of every source (`:58`, `:184-188`) | DESIGNED (SPEC audited, `eb92ff7b`); step 0 waits on `E39` and `E258` built (`:82`) | nothing yet |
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
| P9 | P7's subject with the tree's `PoolR` text, `ports/fd` imported: a root's own `(data Pool ((n I64)))`, then the `porttype` control. (a) `pool-write`'s result bound by `let` and closed twice; (b) one `pool-write`, one `pool-close`, one `fd-close` | (a) refused both ways, `load: field binder usage mismatch` for `data` and the let-at-omega text for `porttype`: `PoolR`'s `1` field carries the obligation through quantity scaling. (b) **both compile and run, exit 9.** The linear bit is load-bearing for no route the probes found; (b) is the root a gate needs to see it compared |

**The census, by script over `git ls-tree HEAD`.** 84 distinct keys: 16 + 24 + 44. Declarations
of a key across `lib/`, `prog/` and `tools/test/samples/`: four names at two types, as
`memory-discipline-M2.md:414-420` found (`print`, `exit`, `open-rw`, `close`), and `poll`
declared nowhere. Inline roots in `tools/test/*.sh` and `prog/gate-*.chiral`: two at another
type, Phase 37's L2 `put` and L3 `read` (`extern-honesty.sh:105`, `:108`), each a pure spine. ⚑ *2026-11-07: a re-run at `99cbb5bf` adds `write-fd` at `(=> I64 Bytes (refine I64 (> 0)))` in `tools/test/samples/punch/runs_extern_refined_result_trusted.prog:4`, E-F8's evidence (`records/findings.md:5073`). Under this row it is refused at load, and no extern without a row lowers, so E-F8, a refined extern result taken on trust, narrows to a refinement a row's own text carries; that re-measure is owed to `checker-core/CK33`, PRB-132's owner (`E262-one-table-every-compiler-known-SPEC.md:79`, `:319-327`).*
The data and porttypes the 83 declared types name, closed under fields: 22, of which `Bool`,
`Unit`, `Cover`, `Pix` in the prelude, `Fd`, `Sock`, `LSock`, `Pool` and six results in
`lib/ports/` (`ConnR`, `PoolR`, `PoolReadR`, `RecvR`, `SendR`, `SockPairR`), `SpawnRes`, `Child`, `Reap`, `SpawnErr`, `ExitStatus`, `RunEnd` in
`lib/runtime/proc.chiral`, and `Backend`, `BePeekR` in `prog/prapanca/backend.chiral`. ⚑ *2026-11-07: this read 23 with nine `lib/ports/` results, an enumeration summing to 25; re-counted by script at `4171db0c` over the rows' declarations closed under fields, 22 at B0, and `E259`'s five carriers make 27 under its branch B9 (`E262-one-table-every-compiler-known-SPEC.md:79`, `:156`, `:162`).* Two have ⚑ *2026-11-08, `records/enforcement-arc.md` EN-83: `E262`'s pins are 29 under B9 and 24 at B0 at `48d292d9`, after `CgKept` and `CgFault`.*
a second text: `Reap` and `ExitStatus` in `prog/shilpa/turn.chiral:33-46`, which drop all three
refinements of `lib/runtime/proc.chiral:36-56`. Its comment says it redeclares because
`tools-fs.chiral` and `proc.chiral` both define `nul-byte`, and claims "the native layout
matches"; the layout does, the refinements do not, and P4 is what that costs. The compiler's
own closure, `prog/compiler.prog`'s 62 modules (the `(end-module …)` markers of its blob at
`3c373a40`), declares 75 of the 84. The nine it does not are `backend-open`, `be-base`,
`be-peek`, `backend-close`, `close`, `poll`, `raw-proc-spawn`, `run-elf` and `wait`.

**Prior art.** Pinned in FD-151 (`records/findings.md:5026`), seven sources at commit-addressed
URLs, cited here by its pin labels:

- **Rust**, `RUSTHIRINTR` (`compiler/rustc_hir_analysis/src/check/intrinsic.rs` at
  `rust-lang/rust` `4282da70…`). `check_intrinsic_type` matches the intrinsic's name to a
  signature built in the compiler, and `equate_intrinsic_type` (`:14-58`) checks the generic
  counts, then the library's declared signature against it. A name with no arm is refused at
  the declaration (`:751`, `UnrecognizedIntrinsicFunction`), so a codegen arm with no type arm
  is unreachable. The unchecked direction is the other one: the type table, codegen and the
  library are kept in step by a comment (`:216-217`), whose second path is already stale at
  this commit, and a typed intrinsic absent from codegen is not refused but falls back to its
  body (`RUSTCGINTR:875-878`). Named types reach the table through lang items
  (`require_lang_item`, `:241`), a designated declaration's identity, with no layout compared.
  A safety list compared with the library (`:203-207`) is a live Shape A. That is T1, checked
  at the declaration, with totality kept by hand and no data pin.
- **OCaml**, `OCAMLOBJ` and `OCAMLTRPRIM` (`stdlib/obj.ml`, `lambda/translprim.ml` at
  `ocaml/ocaml` `a3641b78…`): `external magic : 'a -> 'b = "%identity"` (`OCAMLOBJ:24`),
  beside `repr` and `obj` (`:22-23`). The `%` name is looked up in the one table that also
  holds the lowering, and an unknown one is refused (`OCAMLTRPRIM:422-426`); the arity is
  checked (`:915-938`). The type is checked against nothing, so the library's own text is the
  cast. That is today's tree with an arity check, which `erase-prim` has for the operators.
- **GHC**, `GHCPRIMOPS` and `GHCCMMPRIM` (`compiler/GHC/Builtin/primops.txt.pp`,
  `compiler/GHC/StgToCmm/Prim.hs` at `ghc/ghc` `20334e1d…`). Note [GHC.Prim]
  (`GHCPRIMOPS:21-84`): primitives "cannot be defined in" source Haskell, one file lists every
  primop with its type, and `genprimopcode` generates the `PrimOp` sum and its properties from
  it (`:48-71`), the code generator matching on that sum. An op missing from codegen is an
  incomplete match on a generated sum, which the pinned evidence shows as a warning, not an
  error (FD-151 §6). The Note's last lines (`:82-84`) are a second hand-kept list: the
  primitive types are listed again in `primTyCons`, and "This task should be delegated to
  genprimopcode in the future". That is T2 for the declaration and §4's Shape B for the ops; for the types, N70's
  leaf goes one step past GHC, in the direction GHC names.

No source compares a named type's structure: Rust pins by lang-item identity, GHC by building
the type in the compiler, OCaml not at all. The data pin of §4 is this design's own, with no
precedent behind it.

## 3. The delta

M2 §8.2 chose T1 and stated it. What is missing once §2 is subtracted:

1. **The rows.** 83 declarations as surface text (84 keys less `poll`), and 22 data or
   porttype declarations, 27 once `E259`'s five carriers join (§2's census). None exists: every type today lives only in the declaring module.
2. **The comparison at load.** Elaborate the row in the program's `SEnv` when a declaration of
   its name arrives, compare by `conv`, and compare each named type's `DataDecl` and linear bit
   with the row's. `load-extern` compares nothing today, and no `DataDecl` equality exists in
   `lib/`.
3. **Totality.** A lowering read from a row, so a key cannot exist without a type. Today the
   three key lists and `prim-table` are independent, and `poll` (P5) is a key nobody types.
4. **A refusal that carries the row's text.** The row's text is evidence beyond the subject,
   so by `diag.chiral:12-18` it is a `Reason` arm, not a `Judg` code.
5. **The census repairs.** Three of the 108 `compile-main` files under `lib/` and `prog/`
   refuse under the table: `e123_porttype_carrier.prog` by type, and `shilpa-probe.prog` and
   `self-extend-probe.prog` by the pin through `prog/shilpa/turn.chiral`.
6. **The folds.** `E258`'s seal check and `E259`'s buffer check each become rows whichever
   builds first, `E82` adds a row, `N28` resolves into this row.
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
  is Rust's comment at `RUSTHIRINTR:216-217` with a test beside it, the form of Rust's own
  safety list and its comparison (`:203-207`, FD-151 (2)).
- **Forbids:** nothing at build. A key added without a row compiles, loads, and lowers at any
  declared type until the gate runs.

#### Shape B: one list carries the type and the lowering
- **Form:** each row is `(name, text, family)`, the family one of `op`, `lib <target>`,
  `cross <wrap>`, and `pass` for a name a front pass removes before lowering (`seal`, `E259`'s
  three seal arms). A name a front pass rewrites and that also names a port keeps the family
  of its port: `scope` is a `cross` row, §5 row 7. A name a front pass *introduces* is a row
  with no text, admitted only when the name holds a space, so no source can spell or declare
  it (`lib/surface/sexp.chiral:72-78`), at the family it lowers by: `E259`'s three exits at
  `lib nb-id`, `E82`'s mark at `cross`, §5 row 11. `crossing-wraps` and `prim2lib-table` keep
  their names as projections of the list, so their six consumers, `sys-linkage`'s derivation
  (`sys-linkage.chiral:93`), H8's port read (`compile-emit.chiral:220-229`) and `E204`'s emit
  check (`compile-emit.chiral:350`) read the same values. `erase-prim` routes a name only
  through its row: `op` to `op-parse`, `lib` to its target, the three inline arms kept for rows
  already in the list. A pass that matches by spelling (`E258`'s `sle-rw`, which `E82`'s arm
  joins) reads its names from their rows, and `prim-table`'s names (`compile-back.chiral:59-64`)
  are rows at `op` or textless rows, so no list keyed by a spelling stands outside the leaf.
  The import graph admits it: `crossing-wraps.chiral` is a prelude-only leaf the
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
- **Form:** `handle-extern` (`parse.chiral:745-766`) holds the `SEnv` and the reader, so it
  elaborates the row, compares, and pins the data before calling `load-extern`.
- **Costs:** the parser grows a type judgment. `load-extern`'s two checks, `E204` and `E159`,
  stay in the loader with the third outside it.
- **Forbids:** nothing more than D.

#### Shape D: elaborate in `handle-extern`, judge in `load-extern`
- **Form:** `handle-extern` looks the name up; for a row it reads, parses and elaborates the
  row's text and each named type's text in its own `env`, the same `parse` and `elab` calls it
  makes on the program's text (`:754-756`), and hands `load-extern` the row's `Core` and
  `DataDecl`s. `load-extern` converts and judges. A name with no row passes as today.
- **Costs:** `load-extern` takes one more argument, `(Maybe Fixed)`. A row whose text names a
  type the program never declared fails to elaborate, and that failure is the row's refusal.
- **Forbids:** a second seat for an extern judgment. `E204`, `E159`, `E258` and the table sit
  in one function, as `E258`'s SPEC already places its own (`E258-sandboxed-seal-SPEC.md:168-174`).

### Settled by the tree

- **The refusal is a `Reason` arm.** A row's text varies by row and is evidence beyond the
  subject, and `diag.chiral`'s taxonomy gives each evidence shape one `Reason` constructor,
  keeping `r-judged` over a `Judg` code for a judgment whose only evidence is its subject
  (`:12-18`, `:95-98`). `E39`'s `(jg-kind-not-erased (kind Str))` (`:113`) is the one `Judg`
  arm with a field, and it carries a kind's name, not a declaration. `E157`'s rule is that a
  refusal carries a value (`loader.chiral:14`). So `(r-fixed-type (what Subject) (row Str))` renders
  `"<name> must be declared at its fixed type, <row>: <name>"`, and
  `(r-fixed-data (what Subject) (dname Str) (row Str))` renders
  `"<name>'s <dname> must be declared as <row>: <name>"`. For `seal` the first is
  `jg-seal-type`'s text exactly (`E258-sandboxed-seal-SPEC.md:176-178`), so D1 to D3 read the
  same.
- **Honesty first, then the table.** `conv` compares the arrow's row (`kernel.chiral:780-782`),
  so a table run first would refuse Phase 37's L2 and L3 (`extern-honesty.sh:105`, `:108`) with
  its own text. `load-extern-honest`'s pure-crossing refusal (`loader.chiral:472-474`) runs
  first, the table after it on both of its passing arms (`:470`, `:473`), then
  `load-extern-linear`. That is M2's seat (`memory-discipline-M2.md:460-461`, "before
  `load-extern-linear`"), placed inside the honest path. The refusal line keeps its text, so
  Phase 37's mutant `m1-load-off`, which patches it (`extern-honesty.sh:214-216`), still
  applies; under it L1 to L4 reach the table and refuse with the table's text, so they still
  read red against E204's. `E258` and `E259` seat their checks before `load-extern-honest`
  (`E258-sandboxed-seal-SPEC.md:168-174`, `E259-region-indexed-buffer-SPEC.md:226-232`), but
  `seal`, the 23 buffer names and the three exits are no crossing keys, so for them the two
  orders agree.
- **The pin is equality.** `Reap` is consumed by `wait` and produced inside `SpawnRes`, so a
  data type sits on both sides of the membrane, and P4 shows a weaker argument type reaching
  the crossing as a false exit. One rule, `DataDecl` equal and the linear bit equal, with field
  types compared by `conv` under the parameters. The linear bit is what tells `E259`'s `Buf`,
  unrestricted data with no constructor, from `Pool`, an indexed porttype, which loads as a
  `DataDecl` with no constructor marked linear (`parse.chiral:785-793`); their `DataDecl`s are
  the same shape. For data with a constructor the bit follows from the fields, since a `1`
  field registers the type (`kernel.chiral:331-334`), so equality of `DataDecl` already fixes
  it; the bit adds information only for a type with no constructor. P9 finds no route where it
  is load-bearing today, since every `Pool` arrives through `PoolR`'s `1` field, and keeps it
  for the rule's sake: an equality with a part left out is a weaker relation, and a crossing
  that mints a `Pool` from unrestricted input would make the bit the only check. P9 (b) is the
  root its mutant needs. A nullary porttype is an atom with no `DataDecl`; it loads as
  `t-primty`, and its pin is a third case: no `sig-data` for the name, and the name in `sig-latoms` (`lib/typing/kernel.chiral:247`), the identity a Rust lang item gives with no layout compared (`RUSTHIRINTR:241`).
  ⚑ *2026-11-07: this said "so `conv` already refuses a program's `(data Fd …)` against it" (`memory-discipline-M2.md:439-445`). Under Shape D the row's text is elaborated in the program's scope, so both sides read `t-tcon "Fd"` and `conv` agrees; `E262`'s SPEC probe P1 forged an `Fd` from an integer, `(case (adopt-fd 7) ((fd k) k))`, and it ran to exit 139 (`E262-one-table-every-compiler-known-SPEC.md:69`).*

## 5. The call

- **Chosen:** Shape B with Shape D. B because it is the only form where the key and the type
  cannot part: GHC's one source for its ops (`GHCPRIMOPS:48-71`), against Rust's hand-kept
  comment (`RUSTHIRINTR:216-217`), one of whose two paths has already drifted at the pinned
  commit (FD-151 (2)), a measured case of what B is chosen against; and the leaf is already
  where the tree keeps the one list both images can see (`crossing-wraps.chiral:5-6`). D
  because `load-extern` is the one extern seat and `E258` and `E259` are specced there.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | `N28` against this row | RESOLVED: one element for both | `N28`'s obligation (`docs/arcs/enforcement-arc.md:582`) is this row's for the operator and byte-library families, with no other effect, cost or tier, so a split is spurious (`docs/definitions/splitting-law.md:19-24`). The mint writes the same `E#` into both cells, so `bug-classes.md:87`, `:468` and `:469`, which name `N28`, resolve with no edit. `N28`'s measured `(extern str-len (-> I64 I64))` becomes a gate row |
| 2 | `e123_porttype_carrier.prog` | RESOLVED: rewritten at the fixed names; its two lines become refusal rows | its header names the subject, a porttype as a def's argument and result peeling (`:3-11`), and gives the re-typing's reason as "zero dependency on E107" (`:13-17`). `E107`'s `fd-close` is committed (`lib/ports/fd.port:22`) and `adopt-fd` is a key (`erase.chiral:120`), so P2 keeps the subject at exit 42. The two original declarations are gate rows Q5 and Q6 |
| 3 | `prog/shilpa/turn.chiral`'s `Reap` and `ExitStatus` | RESOLVED: the three refinements written in | P4 is the hazard and P8 the repair. The `nul-byte` collision stays as its comment states, since resolving it is not this row's. The build edits `:33-46` |
| 4 | `poll`, a crossing key no file declares | RESOLVED: cut | P5. A row needs a declaration some module owns, and none does; `nb-poll` (`lib/ports/sock.port:74`) is the declared name for the same wrapper (`crossing-wraps.chiral:23-24`). `sys-bindings` keeps `nb-sys-poll` through `nb-poll` |
| 5 | `E258`'s check, whichever builds first | RESOLVED | **`E258` first:** this build deletes `seal-fixed-ty`, `seal-unit-ok?`, `load-extern-seal` and the two `Judg` arms with their messages, adds `seal`'s row at family `pass` with the text `jg-seal-type` reads, whose `Unit` the pin then reads, since the row's text names it. D1 to D3 read the same; Phase 60's U row re-pins to `r-fixed-data`'s text in the same commit; `arity.sh`'s `Judg` count drops by two. **This row first:** `E258`'s loader step becomes one row, and its SPEC takes a `revisit` with this build as trigger, D1 to D3 unchanged and U at the pin's text. `E258`'s own check is whole for `seal` and no stand-in (`memory-discipline-M2.md:489-490`), so neither order waits |
| 6 | `E259`'s operations and carriers | RESOLVED: rows, whichever builds first | its SPEC is audited (`eb92ff7b`) and waits on `E39` and `E258` (`E259-region-indexed-buffer-SPEC.md:82`), so it likely builds first. Its 23 fixed types become rows: its 11 buffer routines at `lib` with their `prim2lib-table` targets; the nine names `lower.chiral` lowers by spelling to slot instructions, `buf-get`, `arr-get`, `hbuf-get`, `harr-get`, `bbuf-get`, `bbuf-used`, `buf-put`, `hbuf-put`, `bbuf-put` (`lower.chiral:237-253`, `:336`), and `seal-arr`, `seal-bytes` and `seal-harr`, at `pass`, each test read from its row so a deleted row stops the rewrite and erase refuses the name ⚑ *2026-11-07: this read "the buffer routines at `lib`"; at `4171db0c` nine of them have no `prim2lib` line (`E262-one-table-every-compiler-known-SPEC.md:74`)*; its five carriers become pin rows with no constructor and the linear bit clear; its three exits are textless rows, row 11. M8 question 10's own check (`memory-discipline-M8.md:422`) is then the pin, and it fires at the extern, so `tools/test/samples/e7/a_buf.chiral:1` (⚑ *2026-11-08: was `tools/test/samples/_wip/flag1.prog:4`; `E7` added this sample as Phase 81's row A-buf, compiled, exit 0*) stays legal. **`E259` first:** this build deletes `buf-fixed-ty`, `buf-carriers-empty?`, `load-extern-buf` and the three `Judg` arms with their messages (`:223-237`), about 150 lines; `jg-buf-type`'s text differs from `r-fixed-type`'s, so Phase 61's L1 to L23 re-pin to `r-fixed-type`'s text, C, U and U2 (`:328-331`) to `r-fixed-data`'s, and its mutants on `load-extern-buf` re-aim at the table, in the same commit; `arity.sh`'s `Judg` count drops by three. **This row first:** `E259`'s loader step becomes rows, and its SPEC takes a `revisit` with this build as trigger |
| 7 | `E82`'s `scope` | RESOLVED: a `cross` row, and its mark a textless row at the same wrapper | H8 admits a port only through a `crossing-wraps` key (`compile-emit.chiral:220-229`), and `scope` keeps one `crossing-wraps` row so a profile can admit or refuse it (`memory-discipline-M2.md:239`). `crossing-wraps` is the projection of the `cross` rows, so `scope`'s row is at `cross <wrap>`, its text the type `E82` fixes; the walk `E82` joins (M2's re-audit, `083f3027`) reads `scope` from that row. The mark the walk leaves lowers by a key no source spells (`memory-discipline-M2.md:617`), a textless row at the same wrapper, listed after `scope` so `cw-extern-of`'s first match names `scope` in H8's refusal (`compile-emit.chiral:216-219`). Two keys at one wrapper is `poll` and `nb-poll` today (`crossing-wraps.chiral:23-24`). Added by `E82`, which owes no loader check of its own (`memory-discipline-M2.md:497`) |
| 8 | Retyping a fixed name later | RESOLVED, as a limit | 75 of the 84 are declared in the compiler's own closure, so the running compiler checks a new declaration against its old row and refuses it at `C1`. A fixed type of one of those 75 changes by a new name with its own row and lowering, migrated, then the old one retired, across two promotions; the nine outside the closure (§2) retype in one. No flag turns the check off. `N29` retypes `print`, `put` and `trace`, all three in the closure (`docs/arcs/enforcement-arc.md:583`), and meets this: each becomes a rename; `N47` moves the prelude's declarations without retyping them (`:601`) and does not |
| 9 | The prior art's pins | RESOLVED, by FD-151 | the three compilers pinned at seven sources (`records/findings.md:5026`); its corrections are in §2, and nothing it read contradicts this shape |
| 10 | Field names in the pin | RESOLVED: compared | the simplest equality, and every tracked copy but `turn.chiral`'s agrees in text. The SPEC may relax it to position if a root needs it, and none does |
| 11 | A name a front pass introduces, which no source declares | RESOLVED: a textless row, its name holding a space | `E259`'s exits are `prim-table` and `prim2lib-table` entries named with a space so no program declares or calls one (`E259-region-indexed-buffer-SPEC.md:58`, `:184-188`), and `E82`'s mark is the same at `cross` (row 7). Row 4's rule, a row needs a declaration some module owns, cannot hold for them, and leaving them out of the leaf would give three lowering keys no row. So a row may carry no text exactly when its name holds a space, since an atom ends at whitespace (`sexp.chiral:72-78`) and no `(extern …)` of it can arrive; its type is the TAL signature the pass's `prim-table` entry gives, checked by the TAL checker (`E259`'s TC row). The gate reads both halves: every textless row's name holds a space, and every spelled row has text. `poll` stays cut, since it is spellable and undeclared |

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
  `| E<NN> | **One table of every compiler-known extern's type, fixed at load**: each name the lowering routes by spelling is one row of a prelude-only leaf, its declaration as surface text and its lowering family, so a key cannot exist without a type; a declaration of a row's name is elaborated beside the row in the program's scope and compared by conv, and each data type or porttype the row names is pinned to the tree's declaration and linear bit; a name a front pass introduces is a textless row whose name no source can spell; refused by a Reason that carries the row's text, after E204's pure-crossing refusal | law | Rust check_intrinsic_type; GHC primops.txt.pp; OCaml %identity (FD-151) | shape | requirement 1 of the enforcement arc; PRB-123; the FFI, type-confusion and forged-pointer classes of bug-classes; N28 | SH |`
- **Ledger row:**
  `| E<NN> | extern-table | design | **A compiler-known name loads only at its fixed type.** One leaf of rows, the lowering read from them, the comparison and the data pin in load-extern. Check: a native gate, the judge prog/gate-known-extern.chiral and its front end tools/test/known-extern.sh, with Q1 to Q4 of memory-discipline-M2 §8.2, N28's str-len, e123's two lines, one false declaration per family, a forged BePeekR, an unrefined Reap, a porttype declared as data, a data type with a constructor where the row has none, controls for every family at its fixed text with other binder names, Phase 37's L rows reading E204's text, P9's single-use Pool declared as data, and the totality read off the leaf's text as input, every textless row's name holding a space; the judge's import closure holds neither the leaf, the loader nor erase (records/author-calls.md:545); mutants dropping the conv, the pin, the linear bit, one row, and swapping the order with E204; BUILD RULE C1 == C2 | enforcement/N70, enforcement/N28, PRB-123 | SH |`
- **Size:** about 250 lines added and 80 moved in `lib/`, across the new leaf (83 rows of about
  one line and 22 of one to three, from §2's census), `crossing-wraps.chiral` and `erase.chiral`
  (the two lists become projections), `compile-back.chiral`, `parse.chiral` (about 35),
  `loader.chiral` (about 45, the `DataDecl` equality among them) and `diag.chiral` (about 12).
  `prog/`: `e123_porttype_carrier.prog` and `shilpa/turn.chiral`, about 9 lines. The gate:
  about 250 for the judge, 110 for the front end and 170 over about 28 samples, on `E258`'s
  measured shape (`E258-sandboxed-seal-SPEC.md:182-188`), plus one `run-tests.sh` line at the
  next free phase (62 at this writing: `E257` claims 59, `E258` 60, `E259` 61), `arity.sh`'s
  `Reason` count, and the two anchors of Fork 1. If `E258` is built first, about 40 more lines
  leave `lib/`; if `E259` is, about 150 more, its 23 rows, five carriers and three textless
  rows join the leaf, and Phase 61's rows re-pin (§5 row 6). Compiler source, so the build rule
  holds, and the fixpoint itself checks the 75 rows the compiler declares.
- **Order:** ahead of `E82`'s build. `E258` and `E259` in either order, §5 rows 5 and 6.
- **Roster:** `pack.py --start` moved `N70`'s state from `open` to `designed` (the
  `enforcement/N70` row of [[arcs/enforcement-arc]]). The mint writes the `E#` into `N70` and
  `N28`.
- **Related:** [[arcs/parts/memory-discipline-M2]] §8, [[arcs/parts/memory-discipline-M8]],
  `E204`, `E258`, `E259`, `E82`, [[banks/port]].
