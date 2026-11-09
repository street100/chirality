---
row: checker-core/CK57
arc: checker-core
title: a linear value never sits where it can be read out by copy
kind: law
origin: new
req: 3, 1
status: draft
updated: 2026-11-08
---

# checker-core/CK57: a linear value never sits where it can be read out by copy

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** no program that checks holds a value of a linear type inside a
  value whose reads copy it out. Every container and buffer either refuses a
  linear element type where it is instantiated, or reads by moving. PRB-200's two
  probes are refused at check, each read by an assertion with an admit control
  beside it.
- **Boundary:** PRB-200, the second row of that id (`records/lenses/problems.md:2725`).
  A closure over a linear value is `E260`'s (`checker-core/CK20`). A type variable
  that carries no linearity is `checker-core/CK35`'s. A wildcard arm dropping
  fields is `E269`'s (`checker-core/CK32`).
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records
  as refusing refuses every case it claims to refuse". The rule is `E159`'s binder
  rule as [[banks/capability]] shard B.3 states it, "A held port cannot be
  *copied* into two authorities" (`docs/banks/capability.md:149-150`), and `arrfd`
  copies one. Requirement 1 through the refusal's assertion.
- **Goal:** [[goals/self-hosting]], condition 4, through requirements 1 and 3.

## 2. What the tree holds

- **Bank:** [[banks/capability]] shard B places q1 linearity at `is-linear` and
  `linear-binder-bad` (`docs/banks/capability.md:145-150`, whose kernel line
  numbers predate today's file) and says nothing of containers. [[banks/memory]]
  holds no shard for the region buffer: a grep for `E259` and `buf.chiral` over
  `docs/banks/memory.md` returns nothing, run 2026-11-08. No bank holds a
  refraction of the judgment, as the arc records. No position sweep applies: the
  row designs a kernel rule and no primitive.

Every `lib/` line below is read at HEAD `d334e1e0`, whose `lib/` carries no
working-tree edit. Probes ran on `bin/chirality-bin` sha256 `ff0f419d6e19…`, each
`bin/chirality check` or `run` under the 1024 MB containment, each under 1 s and
20 MB peak. They sit under the session scratchpad's `spec2/` (PRB-200's two) and
`ck57/` (the rest), untracked.

### The carriers and their reads

| what exists | where | rung | reached by |
|---|---|---|---|
| five carriers, every one declared with no constructor: `Buf s A n`, `Bbuf s n`, `Hbuf s n`, `Arr A n`, `Harr n`. Two take an element type, `Buf` and `Arr`, both at `(A (type 0))` | `lib/memory/buf.chiral:34-38` | ENFORCED, Phase 61 (`E259`) | every buffer program |
| the handle is unrestricted by design, "The handle is unrestricted", each operation naming `(st s)`; and "Nothing frees" | `lib/memory/buf.chiral:10-15` | IMPLEMENTED | the comment states the contract `E259` built |
| eight externs bind `(0 A (type 0))`. Three take an `A` at an unwritten seat, so ω: `buf-new` (fills `n` slots from one value, `:41`), `buf-put` (overwrites a slot, `:42`), `buf-grow` (fills the new slots, `:44`). Four copy out or across: `buf-get` (`:43`), `buf-snapshot` (every slot, `:45`), `buf-from-arr` (every slot back in, `:46`), `arr-get` (a `->` read of a frozen array, `:47`). `seal-arr` retypes the block's buffer (`:67`) | `lib/memory/buf.chiral:41-47`, `:67` | ENFORCED, Phase 61 | every buffer program |
| the trust root: `buf-fixed-ty` holds each of the 23 names' type as a literal, and `load-extern-buf` refuses a declaration `conv 0` disagrees with (`jg-buf-type`). The eight `A` binders sit in the literal as `(lxb-p0 (t-type 0) …)`. `lxb-empty?` checks that each carrier has no constructor and reads no parameter kind | `lib/module/loader.chiral:561-606`, `:607-613`, the `conv` at `:619` | ENFORCED, Phase 61 | every load of `memory/buf` |
| the field rule, the one judgment that asks a container about its element: a field at a quantity other than 1 whose type is linear is refused at the constructor, at a build and at a pattern alike | `ctor-field-types`, `lib/typing/kernel.chiral:1231-1243`, the test at `:1238` | IMPLEMENTED, asserted nowhere (`CK15`) | every constructor and pattern |
| the same rule at declaration | `linear-bad?`, `lib/module/loader.chiral:674` | IMPLEMENTED | data install |
| a data type with a quantity-1 field registered linear by name | `grp-register`, `lib/module/loader.chiral:735` (`E242`, `CK31`) | ENFORCED, Phase 45 | every data group |
| linearity judged on the type, `_ false` for every other value, a type variable's neutral among them | `is-linear`, `lib/typing/kernel.chiral:335-340` | IMPLEMENTED | `linear-binder-bad`, `ctor-field-types`, `linear-bad?` |
| a type argument checked against its parameter's kind, where a kind is a universe level and nothing else | `check-tparams`, `lib/typing/kernel.chiral:1255-1266`, the check at `:1262` | IMPLEMENTED | every applied data type |
| application scales the argument's usage by the seat quantity and asks no linearity question of a fresh result | `infer-app2`, `lib/typing/kernel.chiral:1084`, `uscale` at `:1094` | IMPLEMENTED | every application |

The other containers the census reached. `List`, `Maybe` and `Pair` hold their
parameter in an ω field (`lib/prelude/prelude.chiral:20-29`), and `Map` holds `V`
in `mnode`'s ω field (`lib/prelude/map.chiral:19-21`). The 16 parametric `data`
heads in `lib/` and `prog/` (`git grep -E '^\s*\(data [A-Za-z0-9-]+ \(\([A-Za-z]+ \(type' HEAD -- lib prog`,
run 2026-11-08) add `Arr`; `Buf` escapes that pattern because its first parameter
is `(s Region)`. Ports: every port record declares its handles as fields
(`lib/ports/pool.port:15`, `:19`; the multi-line records of `lib/ports/sock.port:22-50`),
so the field rule judges them at load, and the hand-TAL builders construct them at
their declared shape (67 `ti-cona` lines in `lib/lowering/tal/sys.chiral` and 2 in
`lib/lowering/tal/bytes.chiral`, `git grep -c`). No one-line `extern` under `lib/`
names `(List`. The poll path carries descriptors as `I64` (`ReadyFd`,
`lib/runtime/poll.chiral:17`), and `E298`'s kernel buffer is a `Bbuf`
(`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md:40`), so
neither holds a linear element. Polymorphic externs outside `buf.chiral` are
`seal` (`lib/memory/seal.chiral:18`), `exit` and `halt` (`lib/ports/process.port:13-14`),
each with `A` in a result only.

**Instantiations at HEAD.** Every call of the eight externs under `lib/`, `prog/`
and `tools/test/samples/` passes `I64` or a refined `I64` at `A`, and one forwards
a variable (`tools/test/samples/e259/t2_carried.prog:7`). None passes a linear
type. Method: `git grep -o` over each name's head and its type argument.

### Probes

| probe | source | result |
|---|---|---|
| `arrsp` | a linear `Sp` sealed into `(Arr Sp 1)`, `arr-get` twice, each consumed | check OK; run exit 40, the field read twice |
| `arrfd` | `(adopt-fd 7)` sealed into `(Arr Fd 1)`, `fd-close` of `arr-get` twice | check OK (the double close is `E296`'s SPEC measurement, its `:69`) |
| `p1_newdup` | `buf-new s Sp 2 (sp 20)`, slots 0 and 1 each consumed | check OK; exit 40: one value in two slots |
| `p2_putdrop` | `buf-put` of `(sp 7)` over the slot holding `(sp 20)` | check OK; exit 7: the first value dropped |
| `p3_snapdup` | `buf-from-arr` of `(Arr Sp 1)` into a second array, both read | check OK; exit 40 |
| `p4b_mapfd_poly` | `m-insert I64 Fd` of `(adopt-fd 7)`, read twice through a polymorphic `or-else` | check OK |
| `p5b_listwrap_poly` | a polymorphic `push` of `(adopt-fd 7)`, read twice through a polymorphic `hd-or` | check OK |
| `p6_globaldef` | `(def k Sp (sp 20))`, `(get k)` twice | check OK; exit 40 (PRB-161) |
| control `c1_ctor_direct` | `(cons (adopt-fd 7) (nil))` | `load: linear field hd`, exit 1 |
| control `c2_field_omega` | `(data W () (w (f Fd)))` | `load: linear field declared non-1: f`, exit 1 |
| control `p4_mapfd` | `p4b` read out by a `case` on `(Maybe Fd)` at the call site | `load: linear field val`, exit 1 |
| control `c3_arr_i64` | `(Arr I64 1)` read twice | check OK |

So a linear value hides in an unrestricted one by four roads, and the probes name
them. **(i) A carrier with no constructor.** The field rule fires only at a declared
field, `Arr` and `Buf` declare none, and their eight externs bind the element at
`(type 0)` (`arrsp`, `arrfd`, `p1` to `p3`). This is PRB-200. **(ii) A parametric
field filled or read inside a polymorphic body.** `ctor-field-types` judges the
field at the variable, which `is-linear` reads as unrestricted (`:340`), so only a
build or pattern at the concrete type is refused (`p4b`, `p5b` against `c1`, `p4`).
This is PRB-127, `CK35`'s. **(iii) A closure capturing a linear value** returned
across a def, PRB-101's closure half, `E260`'s. **(iv) A global of a linear type**,
read at every reference (`p6`), PRB-161, whose owner cell names `CK35`
(`records/lenses/problems.md`, PRB-161).

**What `CK31` (`E242`) misses, asked by the dispatch.** It registers a data type
linear when a constructor holds a quantity-1 field, by name. It is silent on a
carrier with no constructor, road (i), since there is no field to read, and on a
parametric field at ω instantiated at a linear type inside a polymorphic body,
road (ii), since the field rule judges the variable there. Registration per name
also leaves `(Maybe Fd)` unregistered (`CK35` question 4), which is harmless while
a build or pattern of it is refused.

**Who leans on the answer.** `E296`'s design admits a merge on the premise "A
non-linear value never holds a linear one, since the loader refuses a linear value
in a field at omega" (`docs/arcs/parts/emitted-speed-X16.md:290-291`); its SPEC
found the premise false for buffers (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md:69`)
and gates a row on the hole being open: row LA runs `arrsp` to exit 40 (`:254`), and
mutant M3's red set names LA (`:268`). `E83`'s free admits a cell on an allocation
mark "written at every allocation of a reclaimed linear cell and consumed at its
free" (`docs/elements/specs/E83-alloc-reuse-static-free-reuse-SPEC.md:26`), and its
step 0 stops unless `CK35`'s element is built, with one probe per route
(`:151-160`); the list omits `arrsp`.

**`CK35`'s design, the shape this row composes with.** Shape G1 gives the universe
a quantity, `(type n q)`, gives a registered atom and a registered data type the
linear-capable universe, and orders `qw` below `q1`, so "A type argument at the
wrong universe fails the `check` `infer-app2` and `check-tparams` already make"
(`docs/arcs/parts/checker-core-CK35.md:243-244`, rules at `:287-305`). It is
`blocked` on `records/author-calls.md:756`. That call narrowed to two survivors:
on a signature's type binder the unwritten universe is the unrestricted one under
both; a `data` parameter is either written the same way, (a), or read off its
fields, (a-i), "linear-capable unless a field holds it at ω". The call's census of
15 parametric data types, 14 holding a parameter at ω and `TextZipper` holding it in
none, was taken at `cf5d0522` and checked at `bf5c640f`, and `E259`'s first commit
`4171db0c` is an ancestor of neither (`git merge-base --is-ancestor`, run
2026-11-08). `CK35`'s own census and its universe-site count, 50 lines over 11
files at `f91daa76`, predate `E259` the same way; at HEAD the count is 62 lines over
11 files, and eight of the new lines are `buf-fixed-ty`'s `A` binders.

**Prior art.** FD-193 (`records/findings.md`, the row at the file's end, pinned
2026-11-08) surveys four systems. None reads a non-copyable element out of a shared
container by copy. Two families exist. The element unrestricted under a linear or
shared container: `linear-base`'s array takes its element at an unrestricted arrow
and returns it in `Ur` (`CKLBARR:120`, `:131`), Granule ships arrays of `Float`
only (`CKGRPRIM:712-724`), and Rust's fills demand `Copy` or `Clone`
(`CKRSARREXPR:54`, `CKRSVEC:2555`). The element linear with every read a move and
the container's emptiness checked: Rust refuses the indexed move (`CKRSE0508:1`)
and moves out through `remove`, `swap_remove` and `mem::replace`; Move reads by
reference and destroys a non-`drop` vector only empty, aborting at run time
otherwise (`CKMVVEC:45-46`, `CKMVVECBK:134`); Granule's `ArrayStack`, with the fill
count in the type and `pop` and `swap` returning the element, is commented out
(`CKGRPRIM:594`, `:609`). FD-166 pins Rust's and Move's unbounded type parameter at
no copy and Linear Haskell's unannotated arrow at `%Many`. Unpinned and not leaned
on: Rust's E0507, `linear-base`'s vector, Granule's uniqueness paper.

## 3. The delta

The kernel has no judgment that reaches road (i). A carrier with no constructor
offers the field rule nothing to judge, and the externs that fill and read it bind
the element at a universe that carries no linearity. Road (ii) is the same defect
reached through `List`, `Maybe` and `Map`. Both close under one fact: a type
binder that refuses a linear type at its instantiation. That fact is `CK35`'s
Shape G1, designed and unbuilt. Subtracting it, this row still owes:

1. **The trust-root literals.** `buf-fixed-ty` writes the eight `A` binders as
   `(t-type 0)`. G1's field forces the edit, and the literal must state the
   unrestricted universe, so a module redeclaring `arr-get` at `(type1 0)` fails
   `jg-buf-type`. `CK35`'s site count predates these lines.
2. **The carriers' heads under (a-i).** `Arr` and `Buf` hold their element in no
   field, so (a-i) reads both linear-capable, and the type `(Arr Sp 1)` is formable
   with no value of it buildable. Under (a) both read unrestricted. The `:756`
   census does not count them.
3. **The assertions.** Nothing refuses roads (i) or (ii) today, so no gate row
   exists: `arrsp`, `arrfd`, `p1` to `p3`, `p4b` and `p5b` refused, `c3` admitted,
   and a mutant that reddens the buffer rows.
4. **The two gates that lean on the hole.** `E296`'s LA and M3's LA stop compiling
   once the refusal lands. `E83`'s step 0 carries no buffer probe.

Road (iii) is `E260`'s and road (iv) is PRB-161's; neither is subtracted here.

**Verdict:** a real delta, and every part of it rides `CK35`'s element.

## 4. The shapes

### Shape A: refuse a linear element at every copying container
- **Form:** each container's element parameter, and every extern binding it, is
  the unrestricted universe. Under G1 that is `(0 A (type 0))` as written today on
  all eight externs, under either survivor of `:756`, and `check` of `Sp` against
  it fails at `infer-app2`. The literals in `buf-fixed-ty` state the same universe.
  `List`, `Maybe`, `Pair` and `Map` are refused at the polymorphic binders that
  fill and read them (`push`, `m-insert`, `or-else`), which G1 refuses for the same
  reason.
- **Costs:** eight literal lines in `lib/module/loader.chiral`, inside the build
  G1 already forces; gate rows. No body changes: no site instantiates a buffer at a
  linear type (§2).
- **Forbids:** a value of linear type entering any buffer, so no read of one can
  exist. A double use is unconstructible because the container is. A table of
  linear handles, which nothing in the tree builds.

### Shape B: a read that moves the element out
- **Form:** a separate carrier whose handle is linear: a per-index initialiser in
  place of a fill value, a swap that returns the slot's element for a new one
  (`mem::replace`, Granule's unbuilt `swap`), and a drain that hands every element
  to a linear continuation in place of a drop. A take that empties a slot needs
  either the fill count in the type (Granule's `ArrayStack`) or a run-time check
  (Move's `destroy_empty`).
- **Costs:** a new carrier family with its own trust-root literals, lowering and
  gate, beside `E259`'s. `Buf` and `Arr` cannot become it: their handle is
  unrestricted by contract (`buf.chiral:10`), `buf-snapshot` and `seal-arr` share a
  frozen array, and `E296` merges two reads of one (its `:69`). A consuming read
  over a shared array forbids nothing.
- **Forbids:** a double use, statically under the swap form and dynamically under
  the take form. It forbids road (i) only for the new carrier; `Arr Sp` still needs
  Shape A.

### Shape C: a local refusal at the eight externs
- **Form:** `load-extern-buf` marks the eight names, and `infer-app2` asks
  `is-linear` of the type argument when it instantiates one of them.
- **Costs:** a name test in the kernel; no universe edit.
- **Forbids:** road (i) at those eight names. Road (ii) stays open, as does any
  container added later. This is `CK35`'s Shape G2 restricted to one module, which
  `CK35` §5 refused because a test bolted onto each instantiating site leaves the
  next site open (`docs/arcs/parts/checker-core-CK35.md:270-280`).

## 5. The call

- **Chosen:** Shape A, carried by `CK35`'s element. It makes the double use
  unconstructible at the type, which is the form [[PRINCIPLES]] P4 asks for: "Enforce
  it by making the well-behaved shape (typed, bounded, terminating) the easy,
  default, low-ceremony thing, and the risky shape the one you opt into loudly"
  (`PRINCIPLES.md:127-129`). Every container in the tree holds copyable values (§2,
  zero linear instantiations), so the default costs nothing written, and a
  container of linear handles is the loud opt-in Shape B would be when a consumer
  asks. Shape C is the stand-in `CK35` §5 already refused. Shape A needs no rule of
  its own: G1's `check` at the binder is the refusal, so this row adds literals and
  rows to that element and mints nothing.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Refuse a linear element, or move it out | RESOLVED: refuse, Shape A | P4 (`PRINCIPLES.md:126-131`); §2's census, no buffer instantiated at a linear type; FD-193, where the move-out family needs a linear container and an emptiness check, and `E259`'s handle is unrestricted by contract (`buf.chiral:10`) |
| 2 | Where the refusal lives | RESOLVED: `CK35`'s universe, at the binder | `docs/arcs/parts/checker-core-CK35.md:276-283`; Shape C's *Forbids* |
| 3 | The default spelling | DEFERRED to `checker-core/CK35`, author call `records/author-calls.md:756` | every buffer operation is a signature, and a signature's unwritten universe is unrestricted under both survivors, so Shape A holds whichever is ruled |
| 4 | `Arr` and `Buf` heads under (a-i) | DEFERRED to `checker-core/CK35` with `:756`: the call's census predates both carriers | under (a-i) the type `(Arr Sp 1)` is formable and no value of it is: every way into or out of a carrier is one of the eight pinned signatures. Under (a) the type itself is refused. Row R14 below takes its want from the ruled arm. Carried to the session as a fact for `:756`, with no new call |
| 5 | The literals' universe | RESOLVED: unrestricted, written in `buf-fixed-ty` | `jg-buf-type` compares the whole declaration (`loader.chiral:619`), so the literal is where a redeclared `(type1 0)` is caught |
| 6 | `buf-put`'s overwrite drops the old element (`p2`) | RESOLVED: closed by Shape A | only an unrestricted value can be in the slot it overwrites |
| 7 | How `E83` composes | RESOLVED: its step 0 gains `arrsp` refused at check | `E83` frees a linear cell at its destructive case. Through road (i) two cases receive one cell: with no allocation between them the second free finds its mark consumed and exits 3; with a constructor of the same type and class between them the cell is reused, the mark is the new owner's, and the second case frees a live cell undetected. Its step 0 already requires `CK35` built (`E83` SPEC `:151-160`), so the row is a probe beside q1 |
| 8 | How `E296` composes | RESOLVED: its premise holds for buffer reads once `CK35` builds; LA retires | the design's premise at `emitted-speed-X16.md:290-291` becomes true for `i-sget`. Row LA (`E296` SPEC `:254`) stops compiling, so whichever of `E296` and `CK35` builds second removes LA and drops LA from M3's red set (`:268`). Rule 3's linear test stays for `i-con` and `i-call`, rows L3 and LC |
| 9 | Order with `E260` | RESOLVED: whichever of `E260` and `CK35` builds second carries row G6 | `CK35` question 9 (`checker-core-CK35.md:323`): a marked arrow inhabits the linear-capable universe only once both exist. Until then a returned closure over a linear value passes at the fill seat as a fresh call result |
| 10 | Order with the kernel elements specced ahead | RESOLVED: none waits on this row; one shares a site with `CK35` | `E293` (`CK46`) moves a data type's universe level off its fields at `finish-tcon` (`kernel.chiral:1267`), the function G1's rule 2 edits for the qualifier; whichever builds second carries both fields. `E290`, `E291` and `CK56` solve constructor parameters, and the buffer carriers have no constructor. `E297` builds non-linear cells at erase, and `E298`'s carrier is a `Bbuf` over `I64` |
| 11 | Road (iv), a global of a linear type (`p6`) | DEFERRED to `checker-core/CK35`, PRB-161's owner | reported as a hole: `CK35`'s rules 1 to 6 (`checker-core-CK35.md:287-305`) name no global, so its build does not refuse `p6` |

## 6. The mint packet

- **Elements:** none of its own. The literals cannot change before G1 gives the
  universe its field, and the refusal is G1's `check`, so the two constrain each
  other and one element covers both, the way `E7` took `CK16`'s missing half. This
  row's element cell takes `CK35`'s number when that mints, and the row moves with
  it.
- **Band:** `UNASSIGNED`, as `CK35`'s.
- **What `CK35`'s mint packet gains**, by a `revisit` of `checker-core/CK35` with
  this design as its trigger (AMEND):
  - in its catalog row's module list, nothing new: `lib/module/loader.chiral` is
    listed; its title gains "and every buffer carrier's element (`E259`) refused at
    a linear type";
  - in its ledger row's check, beside R1 to R8 and A1 to A4: R9 `arrsp`, R10
    `arrfd`, R11 `p1_newdup`, R12 `p2_putdrop`, R13 `p3_snapdup`, each refused at
    the type-argument check; R14 `(w a (Arr Sp 1))` on a def's binder with no value
    built, refused under arm (a) and admitted under (a-i); R15 `p4b_mapfd_poly`,
    R16 `p5b_listwrap_poly`, refused at `m-insert`'s and `push`'s binder; A5
    `c3_arr_i64` admitted; G6, a marked closure given to `buf-new`, refused, under
    the later of `E260` and this element; mutant MB, the eight `A` binders written
    linear-capable in both `buf.chiral` and `buf-fixed-ty`, with R9 to R13 its
    pinned red set; `E296`'s LA and M3's LA removed if `E296` is built first;
    `E83`'s step 0 gaining `arrsp` refused;
  - in its *Size*, the universe-site count re-taken at HEAD, 62 lines over 11
    files, the eight `buf-fixed-ty` lines among them.
- **Size of this row's share:** about 100 lines over 3 files. Eight literal lines
  in `lib/module/loader.chiral`, inside G1's build. Nine fixtures of 6 to 10 lines
  under `tools/test/samples/`, about 75, from the probes in §2. Gate rows and the
  mutant in `CK35`'s gate script, about 15. Two lines in `E296`'s gate if it is
  built first. Basis: the probe sources and `CK35`'s gate sizing (`checker-core-CK35.md:371-384`).
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK35`, `checker-core/CK20`
  (`E260`), `checker-core/CK31` (`E242`), `checker-core/CK46` (`E293`), `E259`,
  `E83`, `E296`, `records/lenses/problems.md` PRB-200, PRB-127, PRB-161,
  [[records/findings]] FD-166, FD-193.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| the `revisit` of `checker-core/CK35` named in §6 | its census, its site count and its gate predate `E259` | a `revisit` run, AMEND, before `CK35` mints |
| `:756`'s census re-taken with `Arr` and `Buf` | (a) and (a-i) differ at both, field-less carriers the call's text does not count | the author-call row, by the session |
| a refusal for a global of a linear type | PRB-161's owner names `CK35`, whose rules do not reach it | a `CK35` revisit or its own row, by the session |
| a [[banks/memory]] shard for the region buffer | no bank names `E259` | a `doc-audit` of [[banks/memory]] |
| a linear-element carrier, Shape B | no consumer in the tree | nothing until one asks |
