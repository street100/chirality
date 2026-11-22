---
row: lowering-and-emit/LE80
arc: lowering-and-emit
title: every porttype gets a runtime carrier, read from what its declaration already says
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE80: every porttype gets a runtime carrier

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `5075377b`, 2026-11-22. `git status --short lib prog/compiler.prog
bin` is empty, so every `lib/` line below reads as committed. The roster row's
scaffold was not run: `pack.py --start` writes the arc file, which the
orchestrating session holds. The row's `state` move from `open` to `designed` is
that session's.

## 1. The obligation

Every type declared with `(porttype ...)` lowers wherever the kernel accepts it:
as a def's parameter or result, as a data field, as an extern's domain or
codomain, and as a closure capture. No def, data type or extern that names a
porttype is dropped for that reason, silently or with a record.

It serves requirement 8, *"Every def that loads lowers, or the refusal names
why"*, under the 2026-11-22 direction that confines the refusal clause to forms
with no meaning below the type check (`docs/arcs/lowering-and-emit-arc.md:245`,
`:731-735`). A porttype value has a meaning below the check: it is a host
handle, and the routines that consume it already run for six of the ten.
Cause C1 of the 2026-11-22 inventory is this row's subject (`records/lowering-and-emit.md`
LE-33).

Two conditions bind the carrier beyond lowering:

- **Cap.** A capability is "a typed value with no untyped level to forge it at"
  (`docs/decisions/decision-capability-model.md:21-24`). The carrier keeps that
  true at the typed floor.
- **Secret.** `Secret`'s bytes leave only through `secret-reveal`
  (`lib/capability/secret.chiral:3-7`). The carrier keeps that true below the
  check.

## 2. What the tree holds

### The banks

- [[banks/capability]] Shard B, mechanism 1: *"the porttype has no constructor"*,
  so a `Sock` is unspeakable at the surface and only a host-bound `extern` yields
  one (`docs/banks/capability.md:135-140`). Mechanism 3 is q=1 linearity
  (`:145-150`). Both are judged above the floor.
- [[banks/erasure]] shard I: erase classes each data type by `data-class`,
  *"a carrier erases to nothing"* (`docs/banks/erasure.md:86`). The classifier's
  own comment names the porttype: *"a carrier has no constructor (a porttype,
  E259's buffers: the word is whatever routine made it)"*
  (`lib/lowering/tal/erase.chiral:73-79`, `dc-carrier` at `:95`).
- [[banks/port]] holds the port set and the registries. It states no runtime
  representation for any porttype.

### What a porttype declaration says

| form | loads as | where |
|---|---|---|
| `(porttype X)` | an opaque linear atom: `X` added to `sig-latoms`, the surface resolving `X` as a prim type, so the kernel term is `t-primty "X"` | `lib/surface/parse.chiral:787-801`, `lib/module/loader.chiral:663-675`, `lib/module/loader.chiral:47` |
| `(porttype X (i ty)...)` | an empty data declaration over the index parameters, marked linear in `sig-ldatas`, so the kernel term is `t-tcon "X" args` | `lib/surface/parse.chiral:802-812` |

The kernel reads the two as one concept in two registries: *"latoms for a
`porttype` atom, ldatas for an indexed porttype"* (`lib/typing/kernel.chiral:390-398`).
The port floor's header states the whole content of the declaration: *"the
kernel learns nothing about it except that it exists and that B-ness lives in the
type"* (`lib/ports/ports.chiral:3-5`). **A porttype declaration says nothing about
its runtime representation.** Neither form carries a handle word, a byte buffer
or a token. The representation is whatever the minting routine builds:
`adopt-fd` and `backend-open` are identity peels (`lib/lowering/tal/erase.chiral:166`,
`:170`), `sock-connect` a wrapper that issues `socket` and `connect`
(`lib/lowering/tal/crossing-wraps.chiral:50`).

The census, by grep of `^(porttype` over `lib`, `prog` and `tools` in `.port`,
`.chiral` and `.prog` files: `Cap` 12 declarations (fixtures under
`tools/test/samples/e242`, `e260`, `e265`, `e277`), `Backend` 7, `Fd` 6, `Bld` 2
(indexed, `tools/test/samples/e277/mods/e277-a2.chiral:6`), and one each of
`Clock`, `Env`, `LSock`, `Pool`, `Pty`, `Secret`, `Sock`, `Timer`. Two shell
gates declare `Cap` inline (`tools/test/linear-mint.sh`, `tools/test/diag.sh`).

### How a porttype is carried today

| porttype | floor type | route | where |
|---|---|---|---|
| `Sock`, `LSock`, `Fd`, `Clock`, `Timer`, `Env` | `nt-i64` | the closed list `porttype-word?` | `lib/lowering/compile-front.chiral:42-50`, consulted at `:97` |
| `Backend` | `nt-str` | the closed list `porttype-str?`, marked STOPGAP | `:52-60`, consulted at `:96` |
| `Pool n`, `Bld s n c` | `nt-data "Pool" (nt-word)`, through the `t-tcon` arm and the kind map, the index read as a word | `:98`, `:111-118`; the empty declaration reaches `datas->n-k` as an `NData` with no constructor | `:390-397` |
| every other nullary porttype: `Pty`, `Secret`, `Cap` | `(none)` | the default arm | `:102` |

The STOPGAP comment names the general fix as *"a per-porttype declared carrier,
consulted like `latoms`"*, deferred by `E123` §6 (`:54-56`;
`docs/elements/specs/E123-native-porttype-carrier-SPEC.md:73`, `:152-155`) and
again by `E144` (`docs/elements/specs/E144-str-porttype-carrier-SPEC.md:39`). No
row took it until this one.

### Where `(none)` drops what

| site | what drops | record |
|---|---|---|
| `peel-globals` `:368` | a def whose kept domain or codomain names the porttype | `sk-peel`, text `:290`, `:297` (*"X has no runtime carrier"*) |
| `datas->n-k` `:396` | a data type with a field of the porttype, whole | none |
| `prims->n` `:475` | an extern whose kept domain or codomain names it | none |

The bridge builds the kind map once from `sig-datas` and threads it to all three
(`:487-491`). The cascade lands in lowering: *"con: unknown data"*, *"case on
unknown data"* and *"extern does not lower"* (`lib/lowering/upper/lower.chiral:349`,
`:408`, `:331`; inventory cause K1).

### The compiler itself

Resolved 2026-11-22 with `chirality_blob_file lib:prog prog/compiler.prog`: 23,340
lines, 68 modules. Its closure declares eight porttypes: `Fd`, `Sock`, `LSock`,
`Pool`, `Pty`, `Clock`, `Timer`, `Env`. `Pty` is the one on neither list. It
reaches the compiler through `ports/ports` importing `ports/pty`
(`lib/ports/ports.chiral` import list). Its drops are the three externs
`adopt-pty`, `pty-read`, `pty-close` and the two data types `PtyAcqR`, `PtyReadR`
(`lib/ports/pty.port:19-38`). `E332`'s SPEC counts the compiler at `59b48619` as
87 externs with 84 lowered and 227 data with 225 lowered, the five above being
the difference (`docs/elements/specs/E332-peel-census-SPEC.md:114-116`). No
compiler def uses any of the five, so their absence emits no different byte.

### The typed floor and what it already refuses

| fact | where |
|---|---|
| `TalTy` is `tt-i64`, `tt-str`, `tt-bytes`, `tt-word`, `tt-data dn targs`; every one is one machine word | `lib/lowering/tal/ssa.chiral:17-23` |
| `tal-ty=?` matches `tt-data` by name; `tt-word` matches anything, either side | `lib/lowering/tal/check.chiral:62-77` |
| an `i-const` inhabits `tt-i64`, `tt-word`, `tt-str`, `tt-bytes`, and no `tt-data` | `:191` |
| `i-con` needs the data declared and the constructor in it | `:195-205` |
| a byte read or write needs a `tt-bytes` handle or a constructor-less declared `Bbuf`; a slot read or write a listed buffer carrier | `:216-242`, `:262-272` |
| erase refuses a constructor on a `dc-carrier` | `lib/lowering/tal/erase.chiral:316-320` |
| an absent data name reads as a carrier at erase and as opaque in the E265 seam walk | `:316`, `:223-226` |

`Pool` and `E259`'s buffers `Buf`, `Arr`, `Hbuf` and `Bbuf` are carried this way
today: a nominal floor type with no constructor (`lib/lowering/compile-back.chiral:68-70`).
The floor checker runs in gates only (PRB-70; `docs/definitions/status-ledger.md`
preserve-check row).

### Secret, its label and its custody

- `Secret` is SEEDED: it *"type-checks and does not lower"*, refused at the carrier
  gate and at the routing gate, whose table holds no row for `secret-seal`,
  `secret-reveal` or `secret-wipe` (`docs/definitions/status-ledger.md:253`).
- `E336` makes a secrecy label mean register residency. The label is `tt-sec`
  over a `TalTy`, added by `E301` step 4 and absent at HEAD (`ssa.chiral:22-23`);
  its rung is `reg` by default and `mem` stated; a `reg` label on a boxed
  representation is refused `rf-boxed`; the label's surface producer waits on
  `crypto-primitives/K68` (`docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:25-48`).
  `LE55`'s §2 records `Secret` as *"type-level only"* (`docs/arcs/parts/lowering-and-emit-LE55.md:109`)
  and sends every labelled value out through `K68`'s declassification alone (`:488`).
- [[arcs/custody-executes-arc]] carries execution: `CU1` the route ruling and the
  list-or-registry fork, `CU2` the classification, `CU3` the table join, `CU4`
  the wipe body zeroing the carrier's span, `CU5` seal and reveal
  (`docs/arcs/custody-executes-arc.md:163-167`). All are `open`.
- The honest limit stands in the source: revealed bytes are ordinary and
  untracked (`lib/capability/secret.chiral:9-13`).

### Rows that touch C1 and lower none of it

`enforcement/N14` (`E332`, SPEC audited, unbuilt) counts the region, and its
mutants `CM1` and `CM2` take their needles inside `porttype-word?`
(`docs/elements/specs/E332-peel-census-SPEC.md:413-414`); its residue sends `Pty`
to `E107`, `terminal/TM1`, `TM2` and `LE48`, and `Secret` to `CU2` (`:357-360`,
`:447-454`). `LE48` (designed) makes the data drop a refusal and deferred *"S3, a
port type's carrier read from its declaration, `Pty` and `Secret` on neither
list"* to a roster row owed (`docs/arcs/parts/lowering-and-emit-LE48.md:192`).
This row is that row. `E315` refuses a root def whose leaf is *"no runtime
carrier"*; `prog/samples/e315/e170-secret-out.chiral:1-5` was moved out of a
root's extent for that reason. `LE70` (`E367`) is reopened as the shrink-only
skip ratchet (LE-32).

### A probe for shape D below

Run 2026-11-22 through `tools/contain/contain.sh -m 1536`: `chirality check` over a
def whose body is `(case p)` on a `(Pool 4)` refuses with `load: empty case`. A
constructor-less linear type cannot be eliminated by an empty case at the kernel,
so carrying a porttype as an empty data opens no ex falso path.

### Prior art

FD-16 surveyed seven production compilers: each stops carrying source types at a
named IR and puts a representation class in its place, and GHC and CompCert ship
the shape of `tt-word` (`records/findings.md:161-169`). FD-15 is TAL's five type
translations, types preserved into typed assembly (`:152-158`). Shape B below is
FD-16's representation class taken one stage early, at the floor checker. Shape C
coarsens where this tree already coarsens, at erase's `data-class`. A grep of
`records/findings.md` for `opaque`, `abstract type` and `existential` finds no row
on how a typed IR carries an abstract host-handle type. That research is owed
and nothing here waits on it: TAL's abstract types, Sing#'s channel endpoints in
Bartok's typed IR, GHC's primitive `Addr#`.

## 3. The delta

The carrier mechanism exists twice and covers seven of ten named porttypes by
list. The indexed form already lowers as a nominal constructor-less type. What is
missing:

1. A nullary porttype off both lists has no carrier, so its defs peel and its
   externs and data types drop. Today that is `Pty`, `Secret` and every fixture
   atom, and it is every porttype anyone declares next.
2. The seven listed porttypes reach the floor as `tt-i64` or `tt-str`. There a
   `Fd` slot accepts any `I64` constant (`check.chiral:70`, `:191`) and a `Backend`
   handle answers to every `Str` reading. The capability's no-constructor
   mechanism stops at the surface for them, while `Pool` carries it to erase.
3. `datas->n` (`compile-front.chiral:398-399`), read by
   `prog/e256-closure-dispatch.prog:79` and `prog/e186-capture-fields.prog:289`,
   builds its map from data declarations alone, so those two gate readers would
   see a different peel from the shipping one once the bridge reads porttypes.

No native routine is in this delta. A def that now lowers and calls `pty-read`,
`secret-reveal` or a fixture's `burn` meets erase's *"prim not in native subset"*
(`erase.chiral:282`), inventory cause C8, which `LE84` owns.

## 4. The shapes

### Shape A: widen the closed lists

Add `Pty` to `porttype-word?`, `Secret` to `porttype-str?` or a third list, and
each fixture atom by name.

- **Costs:** an edit in the compiler for every porttype any module or fixture
  declares; the compiler names application types, the smell `E144` recorded
  (`E144 SPEC:40`). A new porttype drops silently until someone lists it, which
  is cause C1 itself.
- **Forbids:** nothing at the floor. `Fd` stays `tt-i64`; `Secret` as `tt-str` or
  `tt-bytes` is readable by `i-bget` and `i-blen` (`check.chiral:262-268`).

### Shape B: a declared representation per porttype

`E123` §6's registry: a clause on the declaration naming `word`, `str` or
`bytes`, recorded on the `Sig`, mapped by `term->ntalty` to `nt-i64`, `nt-str` or
`nt-bytes`.

- **Costs:** a grammar clause the indexed form cannot misread as an index spec
  (`parse.chiral:802-812` reads every trailing list as one); a tenth `Sig` field
  through every `mk-sig` site (`lib/typing/kernel.chiral:241-255`); edits to ten
  library declarations, twelve fixture files and two shell-inlined fixtures; and
  a choice for an undeclared porttype: refused at load, or defaulted, which is a
  list again.
- **Forbids:** nothing at the floor. A `Cap` declared `word` is inhabited there by
  any `I64` constant, so the floor has an untyped level to forge it at. A
  `Secret` declared `bytes` is readable by any lowered `i-bget`. The declared
  representation is information only the minting routine uses, and the routine
  is hand code that does not read the declaration.

### Shape C: every porttype carried as its own name

A nullary porttype `X` lowers to `nt-data "X" nil`, as `(Pool n)` lowers to
`nt-data "Pool" (nt-word)` today. The floor sees a nominal type with no
constructor; erase sees `E265`'s `dc-carrier`, one word, whatever routine made it.

- **Costs:** in `compile-front.chiral`, both closed lists and their comments
  deleted (`:34-60`); the `t-primty` arm answering `nt-data n nil` for a name in
  `sig-latoms` (`:93-97`); the kind map built from the `Sig` with each latom as a
  zero-parameter entry (`:81-86`, `:487`); `datas->n` taking the `Sig` so its two
  gate readers see the shipping map. Seven porttypes change floor type, `Fd`
  and five others from `tt-i64`, `Backend` from `tt-str`. Erase drops annotations,
  so no emitted byte is expected to move, and the BUILD RULE measures it.
- **Forbids:** at the floor, an `I64` constant in a porttype slot (`:191`,
  `:62-77`); constructing one (`:195-205`, `erase.chiral:316-320`); a byte or slot
  access through one (`:216-242`). So a porttype value enters the floor only as
  the result of an `i-prim` whose extern returns it or an `i-call` whose callee
  is typed to. It forbids any lowered reliance on a representation: only
  routines know it.
- **Limit:** `tt-word` matches every type (`check.chiral:69`), the floor's
  erased-type-variable rule (`ssa.chiral:18-21`). A value laundered through a
  polymorphic position re-enters typed as `tt-word`. The surface check bars that
  program; the floor alone does not.

### Shape D: load the nullary porttype as the indexed form with zero indices

`(porttype X)` loads as an empty data declaration with no parameters plus
`sig-add-linear-data`, the path `parse.chiral:802-812` already takes, so `X` is
`t-tcon "X" nil` and the existing `t-tcon` arm carries it with no
`compile-front` edit.

- **Costs:** it moves the check tier. The two linearity registries merge
  (`kernel.chiral:346`, `:390-398`), `atom-taken?` changes (`loader.chiral:667-675`),
  the pretty-printer and every diagnostic golden that prints a porttype move,
  and that tier is [[arcs/checker-core-arc]]'s. The empty-case hazard is closed
  (§2 probe).
- **Forbids:** at the floor, what Shape C forbids, by the same rules.

## 5. The call

**Shape C.** RESOLVED, by three settled sources.

1. `docs/decisions/decision-capability-model.md:21-24`: a capability is a typed
   value with no untyped level to forge it at. Shapes A and B carry `Cap`, `Fd`
   and `Sock` as `tt-i64`, where an `I64` constant inhabits them. Shape C carries
   [[banks/capability]] Shard B's mechanism 1 (`docs/banks/capability.md:135-140`)
   from the surface to erase.
2. `lib/lowering/tal/erase.chiral:73-79`: `E265` already classes a porttype as a
   constructor-less carrier whose word is whatever routine made it, and `Pool`
   and the four `E259` buffers are carried so today. Shape C finishes a shape the
   tree holds; Shape B would split it.
3. `lib/ports/ports.chiral:3-5`: the declaration states existence and linearity
   and nothing else. Shape C reads exactly that. Shape B adds a clause whose only
   reader would be the compiler's classification of a word the routines never
   consult.

Shape D reaches Shape C's floor and moves the kernel to do it, in another arc's
tier, with nothing gained below the check.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | what a porttype's carrier is | RESOLVED: its own name, constructor-less, `nt-data X args` | the three sources above |
| 2 | how the bridge learns the latoms | RESOLVED: the kind map's reading widens to every nominal type the floor carries, with each parameter's index flag; a latom enters with zero parameters | `kernel.chiral:390-391` reads latoms and ldatas as one concept; a latom and a data cannot share a name (`loader.chiral:667-675`, redeclaration), and `t-primty` never names a data, so membership is unambiguous |
| 3 | `Region` and `Row`, the other non-ground `t-primty` names | DEFERRED(`lowering-and-emit/LE85`) | neither is in `sig-latoms`; both are core atoms (`loader.chiral:668`), so the arm leaves them `(none)`; C2 is `LE85`'s |
| 4 | an `NData` entry per latom | RESOLVED: none written | every reader already reads an absent name as constructor-less: erase's default class (`erase.chiral:316`), the seam walk (`:223-226`), `ck-con` (`check.chiral:201`), `ck-empty-data?` answering false so no byte face opens (`:216-224`); `E332`'s F2 identities count `sig-datas` and stay exact |
| 5 | how `Secret` keeps its secrecy below the check | RESOLVED: by the nominal carrier, see below | `secret.chiral:3-7`; `E336` SPEC §1 |
| 6 | how `Cap` keeps no untyped level | RESOLVED: by the nominal carrier, see below | `decision-capability-model.md:21-32` |
| 7 | the routines behind the newly lowered externs | DEFERRED(`lowering-and-emit/LE84`) | `LE84` owns every extern without a native routine; the owners it reads are `CU3` to `CU5` for `Secret` and `E107`, `terminal/TM1`, `TM2` for `Pty` (`E332 SPEC:357-360`); a fixture's `burn` is C8x, fixed in its fixture |
| 8 | order against `E332` and `E367` | RESOLVED: see below | `E332 SPEC:413-414`, `:447-454`; LE-32 |

### How the carrier keeps Secret secret below the check

The handle word holds whatever `CU5`'s seal routine builds, an address of the
plaintext's cell under either route `CU1` rules. The plaintext is in the cell.
With the carrier `tt-data "Secret" nil`:

- no lowered instruction reads or writes through the handle: `i-bget`, `i-bput`,
  `i-blen`, `i-sget` and `i-sput` each refuse a handle that is neither `tt-bytes`
  nor a listed declared carrier (`check.chiral:236-242`, `:262-272`);
- no lowered instruction builds one: no constructor exists at the floor
  (`:195-205`) or at erase (`erase.chiral:316-320`), and no constant inhabits it
  (`:191`);
- so the routines `secret-seal`, `secret-reveal` and `secret-wipe` are the only
  code that touches the plaintext, which is the single exit
  `lib/capability/secret.chiral:36-45` declares, carried to the floor.

`E336`'s label marks a register whose content is secret. The handle's content
is an address, so the handle takes no label from this row, and `rf-boxed` would
refuse a `reg` label on it anyway. The plaintext's memory custody is `CU4`'s
zeroing of the carrier's span and `CU5`'s reveal. The revealed bytes stay
ordinary until `K68`'s label exists to carry them (`secret.chiral:9-13`; `LE55`
`:488`). Shape B with `nt-bytes` would have given every lowered `i-bget` the
plaintext.

### How the carrier keeps Cap unforgeable

At the floor a `Cap` value has three possible sources and the carrier closes two:
a constant (refused, `check.chiral:191`), a constructor (none exists, `:195-205`),
and an `i-prim` or `i-call` whose signature returns `Cap`. An extern returning a
linear porttype is a `=>` crossing at the surface (`lib/ports/fd.port:28-32`,
`E159`), so the third source is the mint the capability model names, owned by
the module that declares it. Below erase every value is a word, and that is the
trusted code `decision-capability-model.md:28-32` places below the judgment.
The `tt-word` wildcard is §4 Shape C's stated limit.

### What clears

- **In the compiler:** all five silent drops. `adopt-pty`, `pty-read` and
  `pty-close` reach the `NPrim` list and `PtyAcqR` and `PtyReadR` the `NData`
  list, so `prog/compiler.prog` reads 87 of 87 externs and 227 of 227 data at
  `E332`'s count. No compiler def calls them, so `C1 == C2` and `C1` equal to the
  committed binary are expected and measured at build.
- **Across the inventory's program population:** C1's 471 extern drops and 313
  data drops are declarations and clear whole. The four `sk-peel` defs and K1's
  cascade defs peel; each then lowers, or meets `LE84`'s C8 at a call to a
  routine-less extern. That split is a projection; the build re-runs the
  inventory's probe over both populations to measure it.
- **Elsewhere:** `custody-executes/CU2`'s delta is empty once this builds, and
  `CU1`'s second fork (closed list or registry) is answered here; `CU1`'s route
  fork stays with it.

### The order against E332 and E367

- **`E332` (`enforcement/N14`):** LE80 builds first. Built first, `E332`'s residue
  would hold the `Pty` and `Secret` sites this row removes (`E332 SPEC:98-100`),
  which its gate reads as stale, and its mutants `CM1` and `CM2` would lose their
  needles with `porttype-word?`; landing LE80 after it puts a rewrite of another
  lane's gate in this row's commit. Before `E332` builds, its SPEC takes a
  revisit for those two mutants and those region rows. LE80 waits on nothing
  there.
- **`E367` (`LE70`):** no dependency. C1 is silent drops plus four `sk-peel`
  records. LE80 landing first lets the reopened ratchet baseline the smaller
  ledger; landing second, LE80's commit shrinks the ledger by its own records,
  the direction the ratchet admits (LE-32).
- `LE48` and `E315` lose their porttype instances and keep the rest.

## 6. The mint packet

- **One element.** The latom arm, the kind map's widening, the deletion of both
  lists and `datas->n`'s re-pointing constrain each other: deleting the lists
  without the arm drops seven porttypes that lower today, and the arm without
  the map has nothing to consult.
- **Band:** none. This arc reserves no block (`docs/arcs/lowering-and-emit-arc.md`
  frontmatter, bundle line 16), so the mint takes the next number free
  tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).
- **`docs/elements/catalog.md` row:**

  `| E<NN> | **Every porttype is carried as its own name**: a nullary (porttype X) lowers to the nominal floor type nt-data X nil, as an indexed porttype lowers today, read from sig-latoms through the front half's kind map, where a latom is a nominal type of zero parameters; porttype-word? and porttype-str? are deleted and Fd, Sock, LSock, Clock, Timer, Env and Backend move from tt-i64 and tt-str to their own names; datas->n reads the same map. At the floor a porttype value has no constructor, no constant and no byte face, so it enters only as an extern's or a typed callee's result, and erase carries it as E265's constructor-less carrier, one word whatever routine made it. Pty, Secret and every fixture atom lower; prog/compiler.prog's three Pty externs and two Pty data types stop dropping silently | law | none | none | requirement 8 under the 2026-11-22 direction: cause C1, 788 records in 156 roots (records/lowering-and-emit.md LE-33); the capability model's no untyped level to forge at (docs/decisions/decision-capability-model.md:21-24) held at the typed floor; Secret's single exit held below the check. Designed by lowering-and-emit/LE80 | SH |`

- **`docs/elements/ledger.md` row:**

  `| E<NN> | porttype-carrier | design | Every porttype carried as its own name: compile-front.chiral's t-primty arm answers nt-data for a name in sig-latoms, the kind map gains each latom as a zero-parameter entry, porttype-word? and porttype-str? deleted, datas->n takes the Sig (its readers prog/e256-closure-dispatch.prog and prog/e186-capture-fields.prog re-pointed); fd.port and e123_porttype_carrier.prog comments rewritten. Check: a judge over a fixture declaring its own atom plus Pty, Secret, Fd and Pool reads every def, extern and data lowered; e123_porttype_carrier exits 42; floor rows refuse an I64 constant at a porttype slot, a constructor of one and a byte read through a Secret handle, the slot type taken from term->ntalty over the fixture's extern; mutants: the latom arm reverted to none, and latoms carried as nt-i64; the BUILD RULE at C1 == C2 with C1 cmp-equal to the pre-change compiler; the inventory probe re-run, C1 at zero | lowering-and-emit/LE80, E123, E144, E265 | SH |`

- **Size:** about 60 lines of code, net negative. `lib/lowering/compile-front.chiral`
  about 45 changed (27 deleted at `:34-60`, the arm and the map about 10, bridge
  and comment lines the rest), `lib/ports/fd.port:26` two lines, the two gate
  readers one call each, `prog/samples/e123_porttype_carrier.prog`'s header about
  ten. Gate about 240: the judge about 120 on the pattern of
  `prog/e186-capture-fields.prog`, which already imports the front half; the
  script about 60; the fixture about 30; the floor rows about 30. The phase takes
  the first number colliding with nothing (`records/author-calls.md:73`). Basis:
  the line spans cited in §4 Shape C and the two cited gate programs' sizes.
- **Follow-ons named:** `lowering-and-emit/LE84` (the routines), `LE85` (`Region`
  and `Row`), `custody-executes/CU1`, `CU3` to `CU5`. Each exists.

## Residue for the orchestrating session

- The arc row's `state` to `designed` (this run did not write the arc file).
- `custody-executes/CU2`: its delta is empty once this element builds; `CU1`'s
  second fork is answered here. A revisit of both against this design.
- `E123` and `E144`: their catalog and ledger cells state the closed lists
  (`docs/elements/ledger.md:147-148`); a revisit when this element builds.
- `E332`'s SPEC: `CM1`, `CM2` and the `Pty` and `Secret` region rows, revisited
  before it builds (§5 order).
- `LE48` §5 row 4's S3 is this row.
- Research owed, non-blocking: how typed IRs carry an abstract host-handle type
  (§2 Prior art).
- Author questions: none. Every fork above resolves from a settled source.
