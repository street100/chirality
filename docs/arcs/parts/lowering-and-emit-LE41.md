---
row: lowering-and-emit/LE41
arc: lowering-and-emit
title: a hand-written TAL routine names each constructor it builds or cases, and the image join reads its tag, representation and field positions from the declaration the compiler holds
kind: law
origin: new
req: 1, 5
status: draft
updated: 2026-11-08
---

# lowering-and-emit/LE41: a hand-written TAL routine names its constructors

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every constructor a linked hand-written TAL routine builds or
  dispatches on is written as its data type, its constructor and its fields by
  name. The image join computes the tag, the immediate or cell form, each
  field's position and the field count from the declaration text the compiler
  holds for that type, and refuses the emit, naming the routine, when a name
  is absent from its type or a field is missing or doubled. A linked hand
  library that writes a constructor tag, a boxed flag or a field position as a
  number is refused at every emit. The libraries are the three the join links:
  `native-lib` (`lib/lowering/tal/bytes.chiral:812`), `link-lib`, the four
  wrappers and `sys-lib` (`lib/lowering/tal/sys-linkage.chiral:98-99`), and
  `buf-lib` (`bytes.chiral:1007`). A phase runs PRB-190's reorder and the
  refusals.
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], *"Every root that
  verifies an element of this arc is dispatched by a phase"*
  (`docs/arcs/lowering-and-emit-arc.md:179`), the row's own `req` cell at `:675`.
  Requirement 5, *"A name a module defines for itself cannot be broken by another
  module defining the same name"* (`:214-219`), in the reading
  `docs/arcs/parts/lowering-and-emit-LE40.md:30-36` gives it for PRB-188: here
  `ports/sock`'s constructor order is restated by number in `sys.chiral`, so an
  edit to the declaring module breaks the routine that restates it.
- **Goal:** [[goals/self-hosting]] condition 5 through the arc's `goals:` field
  (`docs/arcs/lowering-and-emit-arc.md:11-20`). The claim broken is PRB-188's,
  *"A program the kernel checks runs as typed"* (`records/lenses/problems.md:2613`),
  reached through a value a crossing returns.

## 2. What the tree holds

Measured 2026-11-08 at `d334e1e0`, compiler sha256 `ff0f419d6e19…`. The census
is a scratch S-expression walk over every `ti-fn` body in `sys.chiral`,
`bytes.chiral` and `sys-linkage.chiral`, kept with the probes at this session's
scratchpad `le41/`; each count below is its output.

- **Bank:** [[banks/erasure]] places representation erasure, the step that picks
  a constructor's tag and its immediate or cell form, at
  `lib/lowering/tal/erase.chiral`. Hand-written TAL skips that step: it is
  written in the erased form (`lib/lowering/tal/ir.chiral:9-10`, *"Constructor
  names arrive as tag numbers (declaration order)"*), so its tags never pass
  through erase. [[banks/attack-position]] Shard 7, the crossing, is swept
  (`docs/banks/attack-position.md:136-140`, table at `:224`); every routine in
  this census returns a crossing's result or builds a piece of one, so §5a
  carries that table.
- **The class:** type confusion, CWE-843, `docs/definitions/bug-classes.md:468`.
  Its row lists three routes, and PRB-188's case dispatched by another type's
  tags is a fourth, which `LE40`'s design names (`lowering-and-emit-LE40.md:55-60`).
  A routine building a value at another constructor's tag is the same confusion
  produced on the building side.

### The literal forms

`ti-con (dst) (tag)` and `ti-cona (dst) (tag) (fields)` are the constructing
instructions (`ir.chiral:23-24`); `ti-tcase (src) (boxed Bool) (branches) (dflt)`
dispatches, each branch `((tag binds) code)` (`:44-50`). Lowered code reaches
them through `reify` from erase's output (`lib/lowering/tal/reify.chiral:29`).
Hand-written TAL writes them directly.

| file | routines | `ti-cona` | `ti-con` | `ti-tcase` | branch heads | boxed `true` |
|---|---|---|---|---|---|---|
| `sys.chiral` | 106 | 67 | 0 | 151 | 300 | 6 |
| `bytes.chiral` | 46 | 1 | 5 | 22 | 42 | 2 |
| `sys-linkage.chiral` | 4 | 0 | 0 | 0 | 0 | 0 |

Every number in a `ti-cona` tag, a branch head, a boxed flag and a `ti-cona`
field list's length is a claim about a declaration that nothing reads. The
emitter takes the tag as an immediate (`lib/lowering/mach/emit-core.chiral:155`)
and a bind as a load at `[p + 8(i+1)]` (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:84`).
A field is read by position only through a boxed case's binds: the census
finds no `ti-bget`, `ti-sget` or offset helper applied to a constructor cell,
the one hit being `nb-run-elf` passing the `Reap` cell whole to `nb-wait`
(`sys.chiral:494`).

### The 68 constructions, by the type they build

43 build a declared type. Each was checked by script against its declaration's
constructor index and field count: 43 of 43 agree today.

| type | declared at | built at (`sys.chiral` unless named) | cased in hand TAL at |
|---|---|---|---|
| `SockPairR` | `lib/ports/sock.port:38-40` | `:923`, `:930` | |
| `SendR` | `sock.port:44-46` | `:956`, `:965` | |
| `RecvR` | `sock.port:22-25` | `:1003`, `:1012`, `:1015` | |
| `ConnR` | `sock.port:31-33` | `:1090`, `:1104`, `:1107`, `:1132`, `:1145`, `:1148` | |
| `PoolR` | `lib/ports/pool.port:15` | `:1215` | |
| `PoolReadR` | `pool.port:19` | `:1263` | |
| `Reap` | `lib/runtime/proc.chiral:58-59` | `:493`, `:2858` | `:2896` |
| `Child` | `proc.chiral:63-64` | `:2859` | |
| `SpawnRes` | `proc.chiral:67-69` | `:2860`, `:2861` | |
| `RunEnd` | `proc.chiral:88-90` | `:495`, `:496` | |
| `SpawnErr` | `proc.chiral:49-54` | `:2721`, `:2745`, `:2748`, `:2750`, `:2822`, `:2828`, `:2845` | |
| `ExitStatus` | `proc.chiral:77-81` | `:2884` to `:2887`, `:2904` | |
| `CgKept` | `proc.chiral:32-34` | `:2459`, `:2461`, `:2467`, `:2471`, `:2473` | |
| `CgFault` | `proc.chiral:23-26` | `:2466`, `:2470`, `:2472` | |
| `BePeekR` | `prog/prapanca/backend.chiral:58` | `bytes.chiral:37` | |
| `Bool` | `lib/prelude/prelude.chiral:18` | `ti-con` at `bytes.chiral:84`, `:96`, `:113`, `:335`, `:348` | `bytes.chiral:364` |
| `Cover`, `Pix` | `prelude.chiral:128-129` | | `bytes.chiral:778`, `:780` |

25 build a sum that no declaration states, a protocol between two hand routines:

| producer | its cell | built at | cased at |
|---|---|---|---|
| `nb-rb-own` | `[0][own]` or `[1][errno]` (`sys.chiral:1673`) | `:1695`, `:1723`, `:1736`, `:1737`, `:1744`, `:1745` | `:2766` |
| `nb-rb-loop` | `[0][out][err]` (`:1557`) | `:1579` | `:2694` |
| `nb-rb-cg` | `[0]` with 3 fields or `[1]` with 6 | `:1806` to `:1937`, ten sites | `:2667` |
| `nb-run-bounded`, `nb-rb-parent` | `[0][pid][status][out][err]` or `[1][SpawnErr]` (`:2754-2755`) | `:2722`, `:2723`, `:2746`, `:2749`, `:2751`, `:2823`, `:2829`, `:2846` | `:493`, `:2858` |

Two representation assumptions ride on these numbers beyond the tag. A
nullary constructor of a cell type is built as a cell with no fields
(`se-nomem` at `:2822`, `cf-live` and `cf-grew` at `:2470`, `:2472`), because its
type has a constructor with a field, the rule `all-nullary` states in erase
(`erase.chiral:70`). `Cover` and `Pix` are cased as cells (`bytes.chiral:644-651`),
which `E265` changes (below).

### The 164 compare cases

The remaining `ti-tcase` sites, 145 in `sys.chiral` and 19 in `bytes.chiral`,
dispatch on the result of an `op-eqi`, `op-lti` or `op-lei` with tag 0 as the
true arm, which `sys.chiral:918` states in a comment (*"true=tag0=ERROR"*). That
tag is `Bool`'s `true` (`prelude.chiral:18`) and the encoder's: `op-eqi` emits
`setne` and `op-lti` `setge` (`lib/lowering/x64/mach.chiral:371`, `:373`), so an
equal pair reads 0. The hand routines and the encoder agree with `Bool`'s order
and neither reads it.

### Where the routines enter an image

`emit-elf-m` joins `(app-tfn native-lib (app-tfn link-lib (with-buf-lib obj)))`
(`lib/lowering/compile-emit.chiral:379`): `native-lib` and `link-lib` whole into
every image, `buf-lib` only when the object calls it (`:344-349`, `:369-372`).
`emit-elf-m` takes `NFn`s, literals, the entry and the port set, and no data
declaration (`:376-377`). So a program that never imports `ports/sock` still
links `nb-sys-socketpair`, whose `SockPairR` that program does not declare, and
`BePeekR` is declared only by programs importing `prog/prapanca/backend.chiral`
while `nb-be-peek` sits in every image.

A routine is reached only through a name the lowering routes by its spelling,
a crossing in `crossing-wraps` (`lib/lowering/tal/crossing-wraps.chiral:13-58`,
`socketpair` at `:39`) or a library key in `prim2lib-table` (`erase.chiral:134`
for `be-peek`, `:142` for `bover`), or through another routine. Probe q2 below
shows that the route trusts whatever result type the program declares.

### What fixes the declaration: `E262`

`E262` (ledger `docs/elements/ledger.md:515`, `design`; SPEC audited) makes one
leaf, `lib/lowering/tal/known-externs.chiral`, holding every routed name's
declaration as surface text and `known-pins (List KPin)`, `(kx-pin (dname Str)
(text Str))`, each pinned type's declaration text
(`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:146-156`). A
declaration of a routed name loads only `conv`-equal to its row, and each type
the row names, closed under fields, is declared as the tree declares it,
constructors in order with equal names and fields in order with equal names
(`:17-25`, `:70`). The pins counted at `4171db0c` are 22 (`docs/arcs/parts/enforcement-N70.md:94-98`):
`Bool`, `Unit`, `Cover`, `Pix`, `Fd`, `Sock`, `LSock`, `Pool`, the six `ports/`
results, `SpawnRes`, `Child`, `Reap`, `SpawnErr`, `ExitStatus`, `RunEnd`,
`Backend`, `BePeekR`. That count left out two declared types of the census above,
`CgKept` and `CgFault`: `E257` step 2 added both on 2026-11-08
(`13238271`), after the census `E262` counted at `4171db0c`, and `ExitStatus`
(`proc.chiral:81`) and `SpawnErr` (`:54`) now name `CgKept`. `E262`'s revisit (`7283ec0b`) pins
both, 24 at B0 and 29 under B9 (`E262` SPEC `:79`, `:343-349`), with `T6` holding the closure (`:369-376`).

With `E262` built, a program whose `SockPairR` differs from the pin is refused
at load, so the program-side routes of q1 and q2 close there. What `E262` leaves
open is the routine side: the pin text and the 68 literals are two statements
of one order inside the compiler, and an edit that reorders `sock.port` and its
pin together leaves `sys.chiral:930` building tag 0.

### Probes

Run through `bin/chirality` or `tools/contain/contain.sh -m 1024`, each under 2 s.

| probe | what | result |
|---|---|---|
| q1-plain | `prog/samples/e126_socketpair_drain.prog` blobbed over `lib:prog` and compiled by `bin/chirality-bin` | exit 42 |
| q1-swap | the same root blobbed over `<scratch>:lib:prog`, the scratch root holding `ports/sock.port` with `sp-ok` and `sp-err` swapped, which shadows the tree's copy (`lib/module/resolve.chiral:6-11`) | exit 1: the success built at tag 0 reads as `sp-err`. PRB-190's measurement, reproduced with no file of the tree edited |
| q2 | no `ports/` import; `(data Mine () (m-a (x I64)) (m-b (y I64) (z I64)))`, `(extern socketpair (=> Unit Mine))`, case `m-a` 1, `m-b` 42 | exit 1: `nb-sys-socketpair` builds tag 0 with two fields into `m-a`, whose declaration has one |
| q3 | q2 with `m-a (s Str)` and that arm `(str-len s)` | exit 139: an fd read as a string pointer |
| p4, p5 | `(fd-close (adopt-fd 999))` cased as `unit`, directly and through a `Unit -> Two` function | exit 42 each: `nb-sys-close` returns close's `-9` as the `Unit` word (`sys.chiral:206-209`), and a one-constructor case reads no tag |

q2 and q3 are PRB-123's class (`records/lenses/problems.md:1729`), owned by
`enforcement/N70` and closed by `E262`'s pin. q1-swap is closed by `E262` too,
since the shadowing `SockPairR` fails the pin. The probes stand here as the
witnesses that the literal is read as the declaration's tag today.

### Rungs and the elements on these files

The 152 routines are IMPLEMENTED and reached by every image; no phase or
assertion reads a tag in them. The elements that edit the same files or the
same forms, none built:

| element | state | what it shares |
|---|---|---|
| `E294` | specced, ledger `:547` | resolution of a constructor inside its named type, `find-ddata` and `dctor-index` (`erase.chiral:47`, `:52`); the drop list's shape, each type's name with its constructors' names and field counts (`docs/elements/specs/E294-constructor-resolved-through-own-data-SPEC.md:106`). Its non-goals name this row (`:73`) |
| `E262` | audited, ledger `:515` | the pins this row reads |
| `E265` | audited, ledger `:518` | `data-class` over a constructor list, four classes, `dc-transparent` for one constructor of one field (`E265` SPEC `:163-170`); rewrites `nb-bover-t` to take `Cover` and `Pix` as words (`:117`) and the header at `bytes.chiral:644-651` (`:118`); a seam refusal for an extern meeting a transparent type at a hand routine (`:188-196`) |
| `E83` | design, ledger `:174` | a table `lin-hand-builds` beside `sys-lib`, one row per hand `ti-cona` of a linear record (wrapper, tag, type), and `lin-mark-lib` rewriting each to `ti-conm` at the join; Phase 87's judge lists every hand `ti-cona` with its field count and type (`E83` SPEC `:89`) |
| `E298` | draft, ledger `:551` | `nb-sys-poll`'s new body with a compare case, tag 0 true, and `nb-rb-loop`'s poll (`sys.chiral:308-312`, `:1588-1589`; `E298` SPEC `:84-85`); a judge walking `link-lib` and `native-lib` as TIFn values (`:92`) |
| `E267` | audited, ledger `:520` | `nb-pool-read` returns the `Bytes` alone and `PoolReadR` is built by an `i-con` in lowered code, removing `sys.chiral:1263`'s construction; moves every image (`E267` SPEC `:38-42`) |
| `E263` | audited, ledger `:516` | `ti-calln` and `ti-retn` in `ir.chiral`, `ti-callee` exhaustive over the constructors (`E263` SPEC `:171-173`); leaves all hand TAL as written (`:87-88`) |
| `E266` | audited, ledger `:519` | a refusal in `emit-elf-m` after `E263`'s judge (`E266` SPEC `:85`) and a walk exhaustive over `TCode` (`:89`) |
| `E264` | audited, ledger `:517` | none: it touches no hand-TAL file (`E264` SPEC `:111`, `:116`) and leaves a crossing's product result out (`:70`) |

### Prior art

`records/findings.md` FD-151 (`:5026`) pinned how three compilers fix a
compiler-known name's type: Rust by lang-item identity, GHC by building the
type in the compiler, OCaml not at all (`:5038`). That is `E262`'s side. The
fork this row meets is narrower: how a runtime written below the language
builds the language's constructors. GHC's RTS and OCaml's C stubs both do it,
and no source for either is pinned: a grep of `records/findings.md` for
`caml_alloc`, `Val_int`, `DerivedConstants` and `_closure` returns no pin. What
GHC's runtime reads for a constructor's tag and how OCaml's runtime states a
variant's tag stay unpinned and owed to `research`; no decision below leans on
either.

## 3. The delta

1. **The routines write 173 dispatches and 73 constructions by number.** None is
   read from a declaration, and the 43 declared constructions agree with their
   declarations today by census alone.
2. **The 25 internal constructions and their 5 cases have no declaration.** A
   producer and its consumer agree by being written alike, so a field added to
   `nb-rb-cg`'s `[1]` cell is a read past the cell at `:2667` with nothing to say
   so.
3. **Field counts and field order are positional.** A `ti-cona`'s field list
   and a boxed case's binds are counted against nothing; a declaration whose
   fields are swapped (`recv-r (sock) (bs)`) leaves `:1012` storing the bytes in
   the socket's slot.
4. **The boxed flag is written per case.** It agrees with each type's form today
   and does not follow a change of form: `E265` makes `Cover` and `Pix` words
   and must rewrite `nb-bover-t` by hand for it (`E265` SPEC `:117`).
5. **The join has no declaration to read.** `emit-elf-m` holds none
   (`compile-emit.chiral:376-377`), and the program's own data list lacks the
   types of every unreached routine it links whole.
6. **`E262`'s pins lacked `CgKept` and `CgFault`.** Both are built by
   `nb-cg-kept` (`sys.chiral:2459-2473`); `E262`'s revisit pins both (`E262` SPEC `:362`), so this item is a dependency met and no work of this row.

`E262` supplies the declaration text and fixes the program to it. The delta is
the routines' side: a form that names the constructor, a resolver at the join,
declarations for the four internal sums, and the phase.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: named constructors, resolved against the compiler's declaration texts at the join
- **Form:** two arms join the IR, a named construction
  `(ti-conn (dst I64) (dn Str) (cn Str) (fields (List (Pair Str I64))))`, fields as
  field name and register, and a named dispatch `ti-ncase (src) (dn Str)
  (branches (List (Pair (Pair Str (List (Pair Str I64))) TCode))) (dflt)`, each branch
  a constructor name with its binds named. Every hand routine in the three linked
  libraries is rewritten onto them, the compare cases as `Bool` dispatches. One
  resolver, called by `emit-elf-m` on `native-lib`, `link-lib` and `buf-lib`
  before the join and before `E204`, `E76` and H8 read them, reads `E262`'s
  `known-pins` and a list of the four internal sums' declaration texts beside
  them. For each named form it finds the type by `dn` and the constructor inside
  it, the pair `(dn, cn)` as `E294` resolves it; computes the tag as the
  constructor's index, the form by `E265`'s `data-class` over the constructors'
  field counts (`dc-enum` to `ti-con`, `dc-cell` to `ti-cona`), and each field's
  position from the declaration's field names; and answers the literal
  instruction. It refuses, as an `elf-err` naming the routine, a type or
  constructor absent, a field named twice or missing, a transparent or carrier
  type in hand TAL, and any literal `ti-con`, `ti-cona` or `ti-tcase` left in a
  hand library. The literal-form walk is exhaustive over `TInstr` and `TCode` with no `_` arm, so a later arm carrying a tag, `E83`'s `ti-conm` among them, takes its decision at that site; the walk reads instruction kinds and holds no register's type.
- **Costs:** the two IR arms, with one refusing arm in each exhaustive walker
  over `TInstr` or `TCode` that can meet an unresolved library
  (`emit-core.chiral:51`, `:119`, `:155`; `compile-emit.chiral`'s `blib-code` and
  `plib-code`; `sys-check`'s walk behind `checked-sys-lib`,
  `sys-linkage.chiral:112`). A resolver of about 150 lines. A mechanical rewrite
  of about 360 lines of `sys.chiral` and 74 of `bytes.chiral`. Two generators that link `native-lib` and `link-lib` through `emit` directly, bypassing `emit-elf-m` (`prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`), call the resolver too. Mutant MA's overlay splices literal routines into `bytes.chiral` (`tools/test/i64-str.sh:47`, `:123`), and three needles name literal forms the rewrite removes, `run-bounded.sh`'s M4 (`tools/test/run-bounded.sh:162-164`) and `run-cgroup.sh`'s ME and MD (`tools/test/run-cgroup.sh:239`, `:243`); each is re-aimed with its red set unchanged. Four declaration
  texts. Resolution at every compile over about 700 named sites against 28
  texts at B0, 33 under B9 (`E262` SPEC `:79`). Waits on `E262`.
- **Forbids:** a tag, boxed flag, field position or field count written by hand
  in a constructing or dispatching instruction of a linked library; a hand routine whose constructor drifts from its
  declaration's order, since both read one text; an internal protocol whose
  two ends disagree, since both name one declaration. Wanted, and the row's
  title. Leaves open a constructor's word made by `ti-const`, arithmetic or a syscall and returned at an enum type: today only `Unit`, `nb-be-close` computing it as `r0 * 0` (`lib/lowering/tal/bytes.chiral:48-51`) and `nb-sys-close` returning `-errno` (§5a), a type whose one constructor no case reads (§6, needed and unrostered). Moves no program's image: each named form resolves to the instruction
  written today, 43 of 43 declared constructions agreeing (§2), all 8 boxed cases binding every field of their constructor and no case carrying a default, so each bind list resolves to today's list.

### Shape B: named constructors, resolved against the program's declarations, the runtime linked on use
- **Form:** Shape A's arms and rewrite, with `emit-elf-m` handed the program's
  data list and `E294`'s drop list, and the hand libraries linked on use as
  `buf-lib` is (`compile-emit.chiral:344-349`), closed over `ti-call` from the
  object plus the substrate's own targets (`nb-arena-grow`,
  `compile-emit.chiral:284-287`), so every linked routine's types are loaded.
- **Costs:** threading the data list through the emit path; a link-on-use
  closure with its substrate roots; every image moves, since every image drops
  the routines it never reaches; the four internal sums still need declarations,
  which no program loads, so the resolver needs a second source for them.
- **Forbids:** what Shape A forbids, against the program's own text. Needs no
  `E262`, and gains nothing over A once `E262` holds the program to the pin.

### Shape C: literal tags kept, each named and checked at the join
- **Form:** each `ti-cona`, `ti-con` and branch head carries `(dn, cn)` beside its
  number; the join checks the number against `E262`'s pin.
- **Costs:** the same naming edit as A, with the literal kept; a check per site
  per compile.
- **Forbids:** a wrong tag reaching an image while the check holds. Leaves the
  number writable and two statements of each order in the source, and a change
  of form (`E265`) still rewrites the routines by hand.

### Shape D: a gate over the routines
- **Form:** a phase reads a side table of every site's `(routine, tag, dn, cn)`
  against the declaring modules, the shape of `E83`'s `lin-hand-builds`.
- **Costs:** a third statement of each order; nothing at compile.
- **Forbids:** an in-tree mismatch at the next suite run. q1-swap, a shadowing
  root, is outside a gate's reach; `E262` closes that route for programs, and the
  in-tree route stays a suite failure after the fact.

## 5. The call

- **Chosen:** Shape A. It is the one shape under which a hand routine cannot
  state a tag, and the one that moves no program's image. B reaches the same
  forbidding at the cost of every image and a second declaration source for the
  internal sums. C and D leave the number writable. A's dependency on `E262` is
  an order: `E262`'s pin is what makes the compiler's text and the program's
  declaration one order, and A reads that text.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which declaration the resolver reads | RESOLVED: `E262`'s `known-pins` text | a routine is reached only through a routed name (§2), and `E262` loads such a name only when every type its row names equals the pin (`E262` SPEC `:17-25`, `:70`), so the pin and the program agree wherever a routine runs; the program's own list lacks every unreached routine's types (`compile-emit.chiral:379`) |
| 2 | Where it runs | RESOLVED: in `emit-elf-m`, before the join and its three checks | every emit refusal is an `elf-err` there (`E266` SPEC `:85`), and the libraries are values the join appends (`compile-emit.chiral:379`). The pins are constant, so a phase running one compile proves resolution succeeds for every compile of that binary |
| 3 | The four internal sums | RESOLVED: each gets a declaration text, read by the same resolver | the row's obligation is that tags are read from a declaration; a protocol with two hand ends is the same confusion (§3 item 2). The texts sit in `E262`'s leaf beside `known-pins` as a second list of the same `KPin` form, named by no row and so pinned against no program, and the resolver refuses a name present in both lists. One reader and one list type (`E262` SPEC `:59`, the leaf every reader already imports) |
| 4 | The 164 compare cases | RESOLVED: written as `Bool` dispatches | they are tags by number in hand TAL; `Bool` is pinned. The word they dispatch on is the encoder's: `setne`, `setge`, `setg` and the fused branches (`x64/mach.chiral:371-375`, `:1227-1231`) put a pair satisfying the compare at 0 by constant, the encoder's statement of `true`'s tag, which `lowering-and-emit/LE47` (`docs/arcs/lowering-and-emit-arc.md:681`) owns. Built alone, this row moves the 164 sites from agreeing with the encoder to agreeing with `Bool`'s pin; the two agree while `true` is tag 0, which `E262`'s `Bool` pin holds for every program. An in-tree reorder of `Bool` with its pin inverts every lowered comparison today (LE47) and, after this row, the 164 hand dispatches with them. This row neither subsumes LE47 nor waits on it: either order is sound, and its phase carries no `Bool` reorder row until LE47 is built |
| 5 | Fields by name or by position | RESOLVED: by name | the census asks for field counts and positions read from the declaration; `E262` compares field names in its pin (`docs/arcs/parts/enforcement-N70.md` §5 row 10, `:290`), so the pin carries the names the resolver maps to positions |
| 6 | The IR seat: arms in `TInstr`/`TCode`, or a separate hand-source type | RESOLVED: arms in the shared IR, the literal forms refused in hand libraries | a second instruction type would restate fourteen `TInstr` arms and every arm `E263` adds; two statements of one thing is the defect `docs/definitions/design-principles.md:22-24` ranks worst. The refusal of literal forms makes the number unwritable where it matters, in a linked library |
| 7 | Transparent and carrier types in hand TAL | RESOLVED: refused by the resolver | after `E265`, `nb-bover-t` takes words (`E265` SPEC `:117`) and no routine builds or cases a one-field type; a routine that does is the case `E265`'s seam names (`:195`), and the resolver sees it directly |
| 8 | `CgKept` and `CgFault` pinned | RESOLVED: `E262` pins both | its revisit (`7283ec0b`) re-took the closure after the two arrived (§2): 24 pins at B0 (`E262` SPEC `:79`), the closure judged by `T6` and mutant `MK9` (`:369-376`). This row's step 0 still stops while either is unpinned at the build's HEAD |
| 9 | `E83`'s `lin-hand-builds` table | DEFERRED(`E83`) | with this row built each construction carries its `dn`, so `lin-mark-lib` reads the type off the instruction and the table restates it. `E83` takes a `revisit` with this row's build as trigger; built first, `E83`'s table is deleted by this row's SPEC |
| 10 | Test generators writing hand TAL (`prog/zero-subject.chiral`, `prog/e273-i64str-subject.chiral`, `prog/e259-region-buffer.prog`) | RESOLVED: their own routines outside the rule, the libraries they link inside it | they hand the emitter object code that forges cells on purpose, which Phase 56 and `E83`'s Phase 87 read raw (`E83` SPEC `:84`); the rule binds the three linked libraries. Two of them link those libraries through `emit` directly (`prog/zero-subject.chiral:99`, `prog/e273-i64str-subject.chiral:52`), so each calls the resolver on `native-lib` and `link-lib` before `emit`, as `emit-elf-m` does, and its own TIFns pass unresolved |

## 5a. The crossing, swept

[[banks/attack-position]] Shard 7 (`docs/banks/attack-position.md:224`), each
class with its state and how this row holds it. The row changes how a
crossing's routine states its result's constructors and adds no crossing.

| class | CWE | today | held by |
|---|---|---|---|
| the kernel writes past the cell it was handed | 787, 120 | PRB-177 | `memory-discipline/M16` (`E298`); untouched here |
| the kernel writes into an immutable or shared cell | 471 | PRB-195 | `M16`; untouched here |
| an extern declared at a type that differs from what the routine does | 686, 843 | declaration side: q2, q3 exit 1 and 139; routine side: 68 literal constructions, 43 of 43 agreeing by census, unread (§2) | declaration side `E262`; routine side this row, by construction: the routine names its constructor and the join computes the tag from the pin the declaration must equal |
| a value forged from an integer at a handle type | 822, 843 | `E262`'s P1 | `E262`'s atom pin; untouched here |
| an argument truncated at the crossing | 197, 681 | | the gate the bank names; untouched here |
| a string without its terminator | 170, 158 | | the bank's type rule; untouched here |
| a kernel error code read as a value | 393, 252 | `nb-sys-close` returns `-errno` as the `Unit` word (`sys.chiral:206-209`), harmless while a one-constructor case reads no tag (p4, p5) | limit: this row resolves constructors and leaves a `Unit` returned as a raw word as it is; `Unit` is `dc-enum` with one constructor, so no tag is read |
| a double fetch from shared memory | 367 | | the bank's limit; untouched here |
| a call the effect row did not grant | 862 | | `E39`; untouched here |

The class this sweep adds to the bank: **a crossing's routine builds its
result at a tag, field count or field order other than its declaration's**,
CWE-843 produced on the routine side, the row at `docs/banks/attack-position.md:239`.
PRB-190 is its incident.

## 6. The mint packet

- **Elements:** one. The named forms, the resolver, the internal declarations
  and the rewrite constrain each other: the forms with no resolver emit nothing,
  the resolver with literal routines left in place reads nothing, and the
  internal sums with no declaration leave the resolver's literal-form refusal
  red.
- **Band:** `UNASSIGNED`. The arc reserves no block (the arc's preamble,
  *reserved element block: none*), so the mint takes the next free number.
- **Catalog row:**
  `| E<NN> | **A hand-written TAL routine names its constructors**: ir gains ti-conn (dst, dn, cn, fields named) and ti-ncase (src, dn, branches named by constructor with binds named); every routine in native-lib, link-lib and buf-lib is written on them, the compare cases as Bool dispatches; emit-elf-m resolves the three libraries before the join against E262's known-pins and four declaration texts for the hand routines' internal sums, the tag the constructor's index in its type, the form by E265's data-class, each field's position by name, refusing a name absent from its type, a field missing or doubled, a transparent or carrier type, and any literal ti-con, ti-cona or ti-tcase in a hand library. Reorders a port and its pin together and the routine follows (PRB-190) | law | runtime constructors stated by name and resolved by the compiler; prior art on GHC's RTS and OCaml's C stubs owed to research | ENGINEERING | PRB-190: 68 hand-TAL constructions and 173 dispatches state their tags by number, and reordering a port's constructors builds the wrong constructor | SH |`
- **Ledger row:**
  `| E<NN> | hand-tal | design | **A hand-written TAL routine names its constructors.** ti-conn and ti-ncase in ir.chiral; a resolver over E262's known-pins and the hand-shape texts, called by emit-elf-m on native-lib, link-lib and buf-lib before the join, E204, E76 and H8, and by zero-subject and e273-i64str-subject before emit; sys.chiral, bytes.chiral rewritten onto the named forms; one arm in each exhaustive TInstr or TCode walker. Check: a phase, R0 PRB-190's repro verbatim, e126_socketpair_drain blobbed over a scratch root whose ports/sock.port swaps sp-ok and sp-err, refused at load naming SockPairR by E262's pin (today exit 1); R1 a compiler built over a scratch lib with sock.port's SockPairR and its pin reordered alike, e126_socketpair_drain exits 42 (today's literal reads 1); R2 to R11 a hand library carrying, one per row, an absent type, an absent constructor, a field name its constructor lacks, a missing field, a doubled field, a transparent type, a literal ti-con, a literal ti-cona, a literal ti-tcase, an internal text whose name is also pinned, each refused at emit naming the routine; R12 the internal sums resolved, nb-run-elf and nb-run-cmd's roots run; mutants MT (tag as index plus one: every image moves, R1 red), MF (fields by position: R1 under a field-swapped pin red), and M2 to M11, one per refusal arm, that arm dropped: its row compiles and no other row moves; S1 every corpus ELF cell equal to step 0's outside roots whose closure holds an edited module; BUILD RULE C1 == C2 | lowering-and-emit/LE41, PRB-190 | SH |`
- **Size:** about 15 files and 740 lines, 500 of them a scripted rewrite.
  `sys.chiral` about 360 lines touched of 2,942 (67 constructions, 151
  dispatches, 300 branch heads, census §2); `bytes.chiral` about 74 of 1,012;
  `ir.chiral` 4; the resolver, a new module beside `ir.chiral`, about 150 by
  `E294`'s lookups and `E265`'s classifier over field counts; `known-externs.chiral`
  about 10 for the four texts; `compile-emit.chiral` about 15; `emit-core.chiral`,
  `sys-check.chiral` and `sys-linkage.chiral` about 10 together; the judge and
  its script about 150 by `LE40`'s phase; `prog/zero-subject.chiral` and `prog/e273-i64str-subject.chiral` about 5 each for the resolver call; MA's overlay, 71 lines of literal routines (`tools/test/samples/e273/nb-i64s-today.chiral`), rewritten by the same script; `run-bounded.sh` and `run-cgroup.sh` 3 needles. **Images:** no program image moves, the two generators' subject ELFs among them.
  Each named form resolves to today's instruction, so the linked bytes are
  today's, and a moved byte at step 0 is a literal that was wrong. The compiler
  and every root whose closure holds `sys.chiral`, `bytes.chiral`, `ir.chiral`
  or `compile-emit.chiral` move because their own source moves; Phase 58's blob
  cell for `prose-lint` (`prog/prose-lint.prog:42`) moves by construction and its
  ELF cell is measured at step 0. Emission is untouched, so the BUILD RULE
  converges at `C1 == C2` (`docs/definitions/working-discipline.md:35-41`).
- **Order:** after `E262` (blocking: the pins, `CgKept` and `CgFault` among
  them). After `E294` and `E265`, whose `find-ddata`/`dctor-index` discipline and
  `data-class` the resolver calls, and after which `nb-bover-t` builds no
  transparent type; landed first, this row's resolver computes the form by
  `all-nullary` and `E265`'s SPEC takes a `revisit`. Before `E83` (question 9).
  Serial with `E298` and `E267` on `sys.chiral` and with `E263` and `E266` on
  `ir.chiral` and `emit-elf-m`, either order, one build at a time: second to land
  writes its new hand lines in the named form or adds its arms to the other's
  walkers. `E298`'s judge walks the libraries as values (`E298` SPEC `:92`) and
  reads them resolved. Serial with `E297` on `emit-elf-m`, whose `reify` call it changes (`E297` SPEC `:58-60`), and which adds no `TInstr` arm. `E264` shares nothing. `lowering-and-emit/LE47` in either order (question 4).
- **Related:** [[arcs/lowering-and-emit-arc]], `lowering-and-emit/LE40` (`E294`),
  `enforcement/N70` (`E262`), `emitted-speed/X1` (`E265`), `memory-discipline/M3`
  (`E83`), `memory-discipline/M16` (`E298`), `records/lenses/problems.md`
  PRB-123, PRB-188, PRB-190, [[records/findings]] FD-151,
  `docs/definitions/bug-classes.md:468`.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| `CgKept` and `CgFault` in `E262`'s pins | the resolver reads the pin for every type a routine builds; `nb-cg-kept` builds both (`sys.chiral:2459-2473`), and `ExitStatus` and `SpawnErr` name `CgKept` (`proc.chiral:81`, `:54`), so `E262`'s closure owes them | met: `E262`'s revisit (`7283ec0b`) pins both (`E262` SPEC `:362`) |
| the encoder's compare result read from `Bool`'s declaration | `op-eqi`, `op-lti` and `op-lei` emit `setne`, `setge` and `setg` so true reads 0 (`x64/mach.chiral:371-375`), and the branch encodings at `:1227-1231` assume it; `Bool`'s order (`prelude.chiral:18`) is stated by the encoder and by nothing that reads it. A reorder of `Bool` and its pin together inverts every comparison | rostered: `lowering-and-emit/LE47` (`docs/arcs/lowering-and-emit-arc.md:681`); question 4 states the relation |
| the new class in the register | §5a's routine-side confusion is in the bank (`docs/banks/attack-position.md:239`) and absent from `docs/definitions/bug-classes.md:468`'s routes | the register |
| prior art on runtime-built constructors | GHC's RTS and OCaml's C stubs build the language's constructors below it; neither is pinned (§2) | a `research` run, an `FD` row |
| a constructor's word made by `ti-const`, arithmetic or a syscall and returned at an enum type | the literal-form refusal reads instruction kinds and holds no register's type (Shape A's literal-form walk), so a routine returning `(ti-const r 1)` at `Bool` passes it. Today the only instances are `Unit`'s, `nb-be-close` (`bytes.chiral:48-51`), `nb-sys-close` (`sys.chiral:206-209`) and the `wrap-*` returns (`sys-linkage.chiral:30-33`), and `Unit`'s one constructor is never read by tag | a check that every return of a routine whose `E262` row names an enum result other than `Unit` ends in a named construction or a call, unrostered |

## 7. Design audit, 2026-11-08

`pipeline-audit` at DESIGN level, HEAD `5517d520`. **Verdict: PASS, minted as
`E300`.** No author-tier FLAG.

**What holds.** Every §2 citation re-opened at HEAD says what §2 says, after the
fixes below: `ir.chiral:9-10`, `:23-24`, `:44-50`; `reify.chiral:29`;
`emit-core.chiral:51`, `:119`, `:155`; `erase.chiral:47`, `:52`, `:70`, `:134`,
`:142`; `compile-emit.chiral:344-349`, `:369-372`, `:376-379`;
`crossing-wraps.chiral:13-58`, `:39`; `resolve.chiral:6-11`;
`sys.chiral:206-209`, `:494`, `:918`; `sock.port:22-25`, `:31-33`, `:38-40`,
`:44-46`; `pool.port:15`, `:19`; `proc.chiral:23-90`, each of the eight types at
its cited span; `backend.chiral:58`; `prelude.chiral:18`, `:128-129`;
`x64/mach.chiral:371-375`; the arc's `:179`, `:214-219`, `:675`, `:681`;
`LE40`'s `:30-36`, `:55-60`; PRB-123 at `problems.md:1729` and the claim at
`:2613`; `bug-classes.md:468`; `attack-position.md:136-140`, `:224`, `:239`;
FD-151 at `findings.md:5026`, `:5038`; the ledger's `:174`, `:515` to `:520`,
`:547`, `:551`; the SPEC spans of `E83`, `E262`, `E263`, `E264`, `E265`, `E266`,
`E267`, `E294` and `E298` named in §2's table; `N70`'s `:94-98`, `:290`.

The census was re-taken by a second S-expression walk (audit scratch
`le41a/`), written apart from the design's script: 106, 46 and 4 routines; 67 and 1 `ti-cona`, 5
`ti-con`, 151 and 22 `ti-tcase`. Each of the 68 constructions' tag and field
count was read against its declaration: 43 declared, all agreeing, and 25
internal, both tables of §2 site for site. 164 cases dispatch on a compare (145
and 19) and 9 on a constructor, every case's branches in tag order. The design's
probe ELFs re-run: q1-plain 42, q1-swap 1, q2 1, q3 139.

**The five hardest tests.**

1. **Every literal form.** `TInstr` has fourteen arms and `TCode` three
   (`ir.chiral:20-49`); a constructor's tag rides in `ti-con`, `ti-cona` and
   `ti-tcase` alone. Every byte-cell instruction in the three files, 51 `ti-bget`,
   35 `ti-blen`, 47 `ti-bptr`, 63 `ti-bput`, 2 `ti-sget` and 4 `ti-sput`, was
   traced to its pointer's definition: none reads or writes a constructor cell,
   the one candidate being `nb-bover`'s `ti-blen` on `Cover`'s bound field, a
   `Bytes` (`bytes.chiral:783`). Two routes sat outside the refusal: an arm added
   later (`E83`'s `ti-conm`), now caught by the walk's exhaustiveness (FIX 3), and
   a constructor's word made by `ti-const`, arithmetic or a syscall, which no
   instruction-kind walk can see (FIX 4). The second has instances for `Unit`
   alone and is named residue.
2. **`LE47`.** The 164 compare cases dispatch on a word the encoder makes by
   constant. This row moves them from agreeing with the encoder to agreeing with
   `Bool`'s pin, and the two agree while `E262` holds `Bool`'s order. It neither
   subsumes `LE47` (the encoder is outside the hand libraries) nor waits on it
   (a `Bool` reorder inverts every lowered comparison before this row too). FIX 5.
3. **No image moves.** A named form becomes its literal instruction before any
   emitter reads it, so the bytes are a function of the literal alone. The literal
   is today's: tags and field counts agree at all 68 sites, all 8 boxed cases bind
   every field, no case carries a default, and branch order is tag order at all
   173. The two generators that call `emit` on the libraries directly were
   unaccounted (FIX 6). Emission and the linked runtime are unchanged, so `C1 ==
   C2` holds.
4. **PRB-190 and PRB-123 as gate rows.** PRB-190's program-side route is
   `E262`'s D7 (`E262` SPEC `:396-400`); the verbatim repro, a shadowing root over
   `ports/sock.port`, was a row nowhere and is now R0 (FIX 7). PRB-123 is gated by
   `E262`'s Q1, Q7 and U2 (`E262` SPEC `:402-404`) and stays that element's.
5. **A mutant per refusal arm.** Shape A names ten refusal arms and the ledger row
   carried four rows and one refusal mutant. FIX 8.

**FIX, applied in place.**

1. §2's pin paragraph and §3 item 6: `E262`'s revisit (`7283ec0b`) pins `CgKept`
   and `CgFault`, 24 at B0 and 29 under B9; the grep that found neither is
   history. §5 row 8 RESOLVED on it, the step-0 stop kept; the needed-and-unrostered
   row marked met.
2. Shape A's costs: 28 texts at B0, 33 under B9.
3. Shape A's form: the literal-form walk exhaustive over `TInstr` and `TCode`
   with no `_` arm.
4. Shape A's forbids narrowed to constructing and dispatching instructions, with
   the immediate-word residual named and a needed-and-unrostered row for it.
5. §5 row 4: the relation to `LE47`, rostered at `docs/arcs/lowering-and-emit-arc.md:681`;
   the encoder's spans corrected to `:371-375` and `:1227-1231`, `op-lei`'s
   `setg` included; the needed-and-unrostered row repointed at `LE47`; §6's order
   names it.
6. §5 row 10 and the costs: `prog/zero-subject.chiral:99` and
   `prog/e273-i64str-subject.chiral:52` link `native-lib` and `link-lib` through
   `emit` and call the resolver; mutant MA's overlay and the needles of
   `run-bounded.sh` M4 and `run-cgroup.sh` ME and MD re-aimed; §6's size 15 files.
7. The ledger row's R0: PRB-190's repro verbatim, refused at load by `E262`'s pin.
8. The ledger row's R2 to R11, one per refusal arm (absent type, absent
   constructor, unknown field name, missing field, doubled field, transparent
   type, literal `ti-con`, literal `ti-cona`, literal `ti-tcase`, an internal name
   also pinned), and M2 to M11, each dropping one arm so that its row alone
   compiles.
9. §5a: the routine-side class is the bank's row at `attack-position.md:239`.
10. §6's order: serial with `E297` on `emit-elf-m` (`E297` SPEC `:58-60`).

**Prior art.** FD-151 stays the pin for `E262`'s side. How GHC's runtime and
OCaml's C stubs state a constructor's tag stays unpinned and owed to `research`
(§6); no decision above rests on either.

**Next.** `design-to-spec` on `E300`, `python3 tools/pack/pack.py E300 --spec --start`.
