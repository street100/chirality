---
row: shrednet/SN14
arc: shrednet
title: the four protocol forms over SN13's columns, one shared target, and the stream establishment module
kind: primitive
origin: new
req: 2
status: draft
updated: 2026-11-22
---

# shrednet/SN14: the four protocol forms, one shared target, and the stream establishment module

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Scaffolded by `pack.py shrednet/SN14 --start` on 2026-11-22; the roster row
> reads `designed` at `docs/arcs/shrednet-arc.md:182`. Citations are to the
> working tree at `1c85fcd5`, re-read at `99ec39f4` by the DESIGN audit of
> 2026-11-22.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:182`): the connection's operations
  split into one module per kind of sending from `SN13`, one `(profile …)`
  form per kind whose `(ports …)` clause is the crossings that kind's modules
  name, judged by `E261`; the `.profile` extension waits for `canvas/G3`.
- **Read against `SN13`'s audited call.** `SN13` replaced *"one module per
  kind"* with its split table (`docs/arcs/parts/shrednet-SN13.md:349-356`) and
  names the clerical rewording as residue (`:453-454`). Under that table and
  revisit SN-10 (`records/shrednet.md:98`), `E357` holds three of the modules
  (`hop-table.chiral`, `sock-link.chiral`, `pool-bus.chiral`;
  `docs/arcs/parts/shrednet-SN7.md:308-309`, decision 24 at `:393`) and
  `SN29` holds the tether's establishment (`SN7` decision 23, `:392`). What
  `SN13` hands this row (`:394-396`) is the stream establishment module
  (`:353`) and the four protocol forms (`:356`), plus the targets and the
  files' kind it deferred here (decision 14, `:375`).
- **What must become true:** `stream-protocol`, `tether-protocol`,
  `pool-bus-protocol` and `connection-protocol` exist as `(profile …)` forms,
  each `(ports …)` clause the column `SN13` fixes (`:329-337`), each with a
  `(target …)` that names a declared target; a program opts into a protocol by
  importing its file; a stream link is opened and accepted over a pathname unix
  socket by a module naming exactly the stream column's establishment
  crossings.
- **Serves:** requirement 2 of [[arcs/shrednet-arc]], *"A protocol is a
  narrowing. Each kind of sending is a protocol narrowing the base connection,
  and a program reaching an operation outside its protocol is refused at check
  time by `E261`"* (`docs/arcs/shrednet-arc.md:142-145`). The mutants, the
  drop-one census and the union census are this element's gate, `SN15`'s row folded into it (`docs/arcs/parts/shrednet-SN15.md` decision 1, §6). ⚑ *Said "the mutants and the union census are `SN15`'s (`:183`)" until 2026-11-22, when `SN15`'s design folded that row into `E379`.*
- **Goal:** [[goals/own-web]], condition 3; the condition's observation 2 reads
  *"by the same profile gate `canvas/G3` instantiates"*
  (`docs/goals/own-web.md:136-138`), and the author's direction is *"one
  fundamental to handle all specific protocols (which we can also further
  narrow without losing features)"* (`:117-119`).

## 2. What the tree holds

Measured 2026-11-22.

**The bank.** [[banks/profile]]: a profile is a name, a manifest of modules
(the imports above the declaration), a frozen port set and a target, the
target a requirement type the composite must satisfy by subtyping
(`docs/banks/profile.md:24-36`). Shard C, the target's rows, is parsed and
judged as types (`:120-134`); Shard D, conformance, has no live referent:
*"nothing in `lib/` decides that a composite satisfies its target's rows"*
(`:146-157`, `:278-281`). `ownership-and-trust/O17` rosters the check, open
and unminted (`docs/arcs/ownership-and-trust-arc.md:70`). [[banks/port]] Shard
8 holds `Sock` and `LSock` as one wire in two states. [[banks/wire]] §1 lists
the wire as design (`docs/banks/wire.md:96`). No bank names a kind of sending;
`SN13` measured the concept as `E261` plus the modules
(`docs/arcs/parts/shrednet-SN13.md:58-64`).

**The form's spelling.**

| fact | where |
|---|---|
| the surface form is `(profile name (ports p...) (target t) [(memory d)] [(total)])`, parsed into the kernel's `Profile` record | `lib/surface/parse.chiral:822`, `:1064-1092`; `lib/typing/kernel.chiral:69-70` |
| `E261` judges every declared profile's port set against the crossings the loaded composite's defs name | `lib/typing/port-gate.chiral:1-25` |
| `.profile` is a tree-wide file kind: *"a named frozen port set"*, which the build consumes and nothing imports; the resolver does not probe it | `MAP.md:12`, `:31`; `bin/chirality-resolve.sh:50-52` |
| "profile" is a language term outside shrednet: the glossary, the decision, the demos, `canvas/G3`, `key-custody/KC82`, `O17` | `docs/definitions/glossary.md:78-79`; `docs/decisions/decision-profiles.md:79-85`; `prog/demo/profile-duo.chiral:13-15`; `docs/arcs/canvas-arc.md:76`; `docs/arcs/key-custody-arc.md:551`; `docs/arcs/ownership-and-trust-arc.md:70` |
| `SN40`'s re-spelling pass: *"profile became protocol except in the `(profile …)` form's name and the `.profile` file kind"*; a protocol is *"still declared through the `(profile …)` gate `E261` judges"* | `docs/arcs/shrednet-arc.md:208`; the arc's ⚑ at `:15`; `:120-121` |
| `SN41`: a protocol's `(profile …)` name is `<kind>-protocol`; `protocol` HOLDS and *"shrednet defines no `Profile`"* | `docs/arcs/parts/shrednet-SN41.md:217-218`, `:229` |
| `SN13`: *"`(profile …)` is the form's name only"* | `docs/arcs/parts/shrednet-SN13.md:50-52` |
| no surface form named `protocol` exists: `git grep` of `"protocol"` and `(protocol ` over `lib` and `prog` finds nothing | measured at `1c85fcd5` |

**The target clause.**

| fact | where |
|---|---|
| a profile needs `(ports …)` and a `(target …)` naming a declared target | `lib/surface/parse.chiral:1072-1085` |
| a target row's type is elaborated and refused unless it is a type; the row's name is never looked up: Phase 4 requires `run`, which no fixture defines | `docs/banks/profile.md:128-130`; `tools/test/profile-target.sh:67`, `:75` |
| a target and a profile of one spelling are two sites under `E342`, so a shrednet profile names its target apart, as `verify-total.chiral` pairs `totalizer` with `p` | `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:48`; `prog/demo/verify-total.chiral:23-25` |
| the demo pattern: a profile file imports the modules it composes, declares its target, then its profile | `prog/demo/profile-duo.chiral:7-15` |

**This run's probes.** Sources under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn14-design/`,
outside the repo, an overlay module tree `ov/sn14p/` resolved by
`chirality_blob_file` over `ov:lib:prog`, compiled by a copy of
`bin/chirality-bin` (sha256 prefix `7aa1941e`) under
`tools/contain/contain.sh -m 1024`. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| T1 | module `sn14p/tgt` declares `(target base-t …)` with two rows at the generic types of `maybe-then` and `with-default` (`lib/prelude/maybe.chiral:15`, `:19`); module `sn14p/prof` imports it and declares `(profile pp (ports put) (target base-t))`; the root imports `sn14p/prof` alone and calls `put` and both defs | compiles, prints `p1`, exits 7 |
| T2 | the root imports `sn14p/prof` and `sn14p/prof2`, the second a profile `(ports put trace)` naming the same imported target | compiles, exits 7: one target serves two profiles, imported once |
| T3 | T2's root calling `trace` | `profile (ports): def compile-main names crossing trace outside the port set of profile pp` |
| T4 | a target row whose type names an undeclared type | `load: unknown name Nope` |
| T5 | a target with a row at a type its def lacks and a row naming no def, under a profile the root imports | compiles, exits 7 |

T1 and T2: a target in its own module, named by profiles in other modules, is
admitted, and rows over generic types elaborate. T3 is `SN13`'s intersection
(`compile-front.chiral:413-420`). T4 and T5 measure Shard C and Shard D as
the bank states them: a row is judged as a type and never against its
provider.

**The columns and the modules.** `SN13`'s sets
(`docs/arcs/parts/shrednet-SN13.md:329-337`) and split (`:349-356`), revisited
into `E357` by SN-10: `hop-table.chiral` names nothing, and every def over the
table, `connection-open`, `connection-put`, `connection-hear`,
`connection-close` among them, is generic in the `buses` type `B`
(`docs/arcs/parts/shrednet-SN7.md:309`); `sock-link.chiral` holds
`hop-table-wake`, `hop-table-step` at `Unit` and `hop-table-close`
(`:355-359`); `pool-bus.chiral` holds `pool-bus-open`, `pool-bus-step`,
`bus-offer` and `pool-bus-close` (`:359`). A stream or tether link enters the
table by `node-link-stream` or `node-link-tether`, pure, taking a `Sock`, a
plan and the table and answering the new id
(`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:82`). ⚑ *2026-11-22, SN-39: each maker takes a `(slot Bool)` first, `true` the slot range 1 to 65534 counted in `next-link`, `false` the local range counted in `next-local` from 65535 (`E357` SPEC §15, SN-33), and the table types `l p B r v k g` (§11, SN-27); said until then: a `Sock`, a plan and the table.*

**The establishment crossings.**

| crossing | declared | lowered | the path |
|---|---|---|---|
| `sock-connect` | `lib/ports/sock.port:63` | `E127`, `lib/lowering/tal/crossing-wraps.chiral:50` | refuses an empty path, 108 bytes or more, or any NUL before it opens a socket (`lib/lowering/tal/sys.chiral:1166-1173`, `E338`) |
| `sock-listen` | `sock.port:73` | `E338`, `crossing-wraps.chiral:51` | the same guard, so never the abstract namespace (`docs/elements/catalog.md:769`) |
| `sock-accept` | `sock.port:74` | `E338`, `crossing-wraps.chiral:52` | `acc-err` hands the `LSock` back (`sock.port:31-35`) |
| `lsock-close` | `sock.port:75` | `crossing-wraps.chiral:55` | |
| `nb-sock-connect-in` | `sock.port:69` | `E129`, `crossing-wraps.chiral:53` | the tether's client; its sites are `SN29`'s (`docs/arcs/shrednet-arc.md:197`). ⚑ *2026-11-22, SN-39: `SN29` (`E403`) connects a tether by two crossings of its own over a connecting porttype in `sock.port`, and this crossing leaves every column, `E129` staying the blocking HTTP client (`docs/arcs/parts/shrednet-SN29.md:305-306`)* |

The three crossings `E356` mints (`sock-send-some`, `sock-recv-some`,
`sock-poll`; ⚑ *said `sock-fd-number` until 2026-11-22, SN-43*) and `clock/TI2`'s routed monotonic read are not declared
yet; `E357` builds after both (`E357` SPEC row T, `:94`), and this row after
`E357`.

**What builds no element here.** The per-program protocol value: `SN40`'s
skeleton holds *"the protocol"* as a field of every connection
(`docs/arcs/shrednet-arc.md:208`), open. A rule naming a protocol is `SN27`'s
(`:195`). Beat values carried by a profile: none, `SN7`'s row puts the
canonical values in `beat.chiral` (`:175`).

**Prior art.** FD-65 (`records/findings.md:2114`): Granule, Petricek's
coeffects and Hack's contexts publish authority as a set a term requires,
*"a smaller set is accepted where a larger one is required"*: the profiles'
intersection, the narrowing direction. OpenBSD's `pledge(2)`, a promise set
judged over a whole process, stays `SN13`'s owed research
(`docs/arcs/parts/shrednet-SN13.md:180-186`, residue 4 at `:455`). No published system
was found sharing one requirement across narrowed permission sets; queries
of `records/findings.md` for `pledge`, `conformance`, `session type`,
`SOMAXCONN`, `EMFILE`: `pledge` matches only an unrelated line (`:4196`), and
`conformance` matches nothing on a shared requirement. FD-206
(`records/findings.md:6049`) pins the pathname bind's `EADDRINUSE` and
`accept`'s behaviour on `AF_UNIX`; its pin of `accept(2)` carries the
descriptor limit's error, `EMFILE` (`LXACCEPT2:215`), LXACCEPT2:216 "The per-process limit on the number of open file descriptors has been reached."

## 3. The delta

1. **The spelling** of the declaring form, which the row's note asks this run
   to settle.
2. **The targets** the four forms name, and whether they share one.
3. **The files' kind and home** before `canvas/G3`.
4. **The stream establishment module**: its defs, what each answers, and the
   crossings it names.
5. **Each form's imports and clause**, against `SN13`'s columns, with the
   crossings not yet declared.

**Verdict:** a real delta: one element, five files and a gate.

## 4. The shapes

**The tree settles three of the five.**

- **The spelling.** The form keeps `(profile …)`. It is the language's form,
  not shrednet's: the parser, the kernel record, `E261`, the `.profile` file
  kind, the glossary and five other arcs use it (§2). `SN40` excepted it from
  the re-spelling by name (`docs/arcs/shrednet-arc.md:208`), and `SN41` spelled
  the names a protocol is declared under as `<kind>-protocol` in that form
  (`docs/arcs/parts/shrednet-SN41.md:217-218`). A protocol is the referent, a
  kind of sending; a `(profile …)` form is how it is declared, and a protocol
  meets the bank's definition of a profile exactly (name, module set, frozen
  port set, target). No `(protocol …)` form exists to follow, and renaming a
  language form is no shrednet row's to do.
- **The files' kind.** `.chiral`, under `lib/protocol/shrednet/`. A `.profile`
  file is consumed by the build and imported by nothing, and the resolver does
  not probe one (`MAP.md:31`; `bin/chirality-resolve.sh:50-52`), so before
  `canvas/G3` a protocol is opted into only by importing a `.chiral` module
  (`SN13` K2, `:87`). The arc keeps the kind `G3`'s
  (`docs/arcs/shrednet-arc.md:120-121`). Each file meets `.profile`'s
  structural test (`MAP.md:12`: zero lambdas, zero externs, names a module
  set), so at `G3` the change is the extension and how a program opts in,
  both `G3`'s.
- **The clauses.** `SN13`'s columns, verbatim (`:329-337`).

**The targets differ genuinely.**

### Shape A: one shared target, the connection's four operations

- **Form:** a fifth file declares `(target base-connection …)` with one row
  each for `connection-open`, `connection-put`, `connection-hear` and
  `connection-close` at the types `E357` lands. Every protocol file imports it
  and names it. The name is requirement 2's own phrase, *"narrowing the base
  connection"* (`docs/arcs/shrednet-arc.md:142-145`).
- **Costs:** one more file. The rows hold no kind's step or close, since those
  differ by kind (`hop-table-step` at `Unit` against `pool-bus-step`;
  `hop-table-close` against `pool-bus-close`). Until `O17` lands, nothing
  judges a row against its def (T5).
- **Forbids:** once `O17` lands, a protocol whose composite lacks the
  connection's put or hear at its type. The four forms then read as one
  target over four port sets, which is the author's *"narrow without losing
  features"* written in the form's own terms: the set shrinks and the target
  stays.

### Shape B: one target per protocol

- **Form:** four targets, each restating A's four rows and adding its kind's
  step, table close and establishment defs.
- **Costs:** four target names apart from the profile names (`E342` SPEC
  `:48`). `<kind>-connection` serves three, and the base has no free spelling:
  `connection` is `Connection`'s constructor (`shrednet-SN7.md:329`), so the
  fourth name is coined. The base rows are written four times. The kind rows
  restate what the protocol file's own imports supply, and the crossings that
  tell kinds apart are already the port set's (`SN13` decision 1, `:362`).
- **Forbids:** A's case, plus a protocol file that drops its kind's module.
  That file also leaves its program an unknown name at load, so the extra
  row catches nothing a load misses.

### Shape C: a program's target, `main` alone

- **Form:** each form names a target requiring `main (=> Unit Unit)`, as
  `verify-total.chiral:23` does.
- **Costs:** the target says nothing about the kind. After `O17` it binds
  every importer to define `main`, gate fixtures and libraries included.
- **Forbids:** nothing about sending.

**The stream establishment module.** It has one free choice, and the tree
nearly settles it. Its defs could answer a raw `Sock`, leaving the program to
call `node-link-stream`, or answer a link already in the table. A raw answer
is the crossing itself, and the module would add nothing. Answering the link
gives the kind a face of its own. A bus join still needs a raw `Sock` for
`bus-offer` (`SN7` decision 18, `:387`), and that program calls `sock-accept`
or `sock-connect` itself, both in `pool-bus-protocol`'s column.

## 5. The call

**Shape A**, with the three settled items and the module answering links. A
is the one target that states what requirement 2 says every protocol narrows
from. It costs one name, taken from the requirement. B coins a name, writes
the same rows four times, and catches nothing a load misses. C states nothing
about sending.

### The files

| file (module key `protocol/shrednet/…`) | heads | imports |
|---|---|---|
| `base-connection.chiral` | `import`, one `target` | `protocol/shrednet/hop-table` |
| `stream-link.chiral` | `import`, `def` | `protocol/shrednet/hop-table`, `ports/sock` |
| `stream-protocol.chiral` | `import`, one `profile` | `base-connection`, `sock-link`, `stream-link`, the `.port` files its column names |
| `tether-protocol.chiral` | `import`, one `profile` | `base-connection`, `sock-link`, `SN29`'s module when it lands, the `.port` files |
| `pool-bus-protocol.chiral` | `import`, one `profile` | `base-connection`, `sock-link`, `stream-link`, `pool-bus`, the `.port` files |
| `connection-protocol.chiral` | `import`, one `profile` | every module above, and `SN29`'s when it lands |

Each `(profile <kind>-protocol (ports …) (target base-connection))`, its
`(ports …)` the column of `SN13` at `:329-337`.

### `stream-link.chiral`

Every def is generic in the table's `CryptoForm` indices and its `buses` type
`B`, as every def over the table is (`shrednet-SN7.md:309`), so a bus
program's table opens stream links too. Every arm answers the table, and
every arm of the accept answers the `LSock`. ⚑ *2026-11-22, SN-39: the table's indices are `l p r v k g`, `l` and `p` instantiated and `r v k g` generic beside `B` (`E357` SPEC §11).*

| def | does | names |
|---|---|---|
| `stream-link-listen` | a listener on a pathname unix socket: answers `sock-listen`'s `LisR` | `sock-listen` |
| `stream-link-accept` | takes the `LSock`, a plan and the table; `sock-accept`, then `node-link-stream` at `slot` `false`, the local range, with the accepted `Sock`; answers the new link id with the `LSock` and the table, or `acc-err`'s message with the `LSock` and the table | `sock-accept` |
| `stream-link-connect` | takes a path, a plan and the table; `sock-connect`, then `node-link-stream` at `slot` `true`, the slot range; answers the new link id with the table, or `conn-err`'s message with the table | `sock-connect` |
| `stream-listener-close` | ends the listener | `lsock-close` |

Two of the four are a crossing and nothing more. They earn their place:
`connection-protocol`'s set is what the kind modules' defs name (`SN13`
decision 12, `:373`), and establishment belongs to the kind (decision 5,
`:366`). If no module named `sock-listen` and `lsock-close`, the base set
would lack them, and no program under it could listen. The result sums and
their constructors are spelled in the SPEC under `SN41`'s prefix rule
(`shrednet-SN41.md:215-218`). If `node-link-stream` gains a refusal arm when
`E357` lands, these defs hand the `Sock` back on it, never close it unasked.

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the declaring form keeps `(profile …)`; protocol names the referent, profile the form | RESOLVED | §4's first settled item: `parse.chiral:822`, `kernel.chiral:69-70`, `MAP.md:12`; `SN40`'s exception (`docs/arcs/shrednet-arc.md:208`), `SN41` (`shrednet-SN41.md:217-218`, `:229`), `SN13` (`:50-52`); the goal calls the gate *"the same profile gate"* (`docs/goals/own-web.md:136-138`) |
| 2 | one target, `base-connection`, named by all four forms; its rows `connection-open`, `connection-put`, `connection-hear`, `connection-close` at the types `E357` lands, written by the SPEC from the landed face | RESOLVED | Shape A; requirement 2 (`docs/arcs/shrednet-arc.md:142-145`) and the author's direction (`docs/goals/own-web.md:117-119`); T1, T2 measure one imported target serving several profiles; `SN13` decision 12 (`:373`) makes `connection-protocol` the base connection, and the target is named for what that widest form declares, as `duo` is the target of the profile `duo` (`prog/demo/profile-duo.chiral:8`, `:13`), the name apart from every profile name per `E342` SPEC `:48`, and `git grep -w` free over `.chiral`, `.prog`, `.port`, `.sh`, `.profile`, `.manifest` at `1c85fcd5`; it carries no reserved component word and equals no reserved bare word (`shrednet-SN41.md:270`) |
| 3 | until `O17`, nothing checks the rows against their defs; this row's gate binds each row's type to its def in a fixture, so a row that drifts from `E357`'s face goes red now | RESOLVED; the general check DEFERRED(`ownership-and-trust/O17`) | T5; `docs/banks/profile.md:146-157`; `docs/arcs/ownership-and-trust-arc.md:70` |
| 4 | the files are `.chiral` under `lib/protocol/shrednet/`, each meeting `.profile`'s structural test; moving them to `.profile`, and opting in by the build in place of an import, is `canvas/G3`'s | RESOLVED for the kind; the move DEFERRED(`canvas/G3`) | `MAP.md:12`, `:31`; `bin/chirality-resolve.sh:50-52`; `docs/arcs/shrednet-arc.md:120-121`; `docs/arcs/canvas-arc.md:76` |
| 5 | each `(ports …)` clause is `SN13`'s column exactly; the crossings `E356` and `clock/TI2` declare are present when this builds, since it builds after `E357`. ⚑ *2026-11-22, measured by `E379`'s SPEC (§2 row C, probes R1, R1b, R1c): every protocol loads the parcel codec, whose header build and `onward-make` name six region externs of `lib/memory/buf.chiral` (`seal-arr`, `seal-bytes`, `buf-new`, `buf-put`, `bbuf-new`, `bbuf-put`), and `E261` as built charges each as a crossing, since `ty-crosses` reads any row entry or row variable as one; no form at the column admitted a program. The six are no crossings: they touch a region the program owns, issue no syscall and carry no `crossing-wraps` row, and the clause stays the column with none of them in it. This element builds after `E261`'s charge reads an extern whose row holds only region entries and row variables as no crossing, a change no row holds yet (residue 4)* | RESOLVED; the read's name DEFERRED(`clock/TI2`) | `docs/arcs/parts/shrednet-SN13.md:329-337`, decisions 3, 17, 18 (`:364`, `:378-379`); `E357` SPEC row T (`:94`); the row is the record of the crossings (`docs/decisions/decision-effect-facets.md:34-35`), a region its own kind of effect (`records/author-calls.md:745`, ruled (d)), `ek-region` its own kind in the row (`lib/typing/effect-row.chiral:20`); the six lower with no crossing row (`lib/lowering/tal/erase.chiral:189-200`); `SC6`'s census left these externs unread (`docs/arcs/parts/syscall-custody-SC6.md:128-133`) |
| 6 | `N3`'s listen-side crossings and `SN43`'s peer-credential read join their columns when they land, `SN43`'s in stream, pool bus and connection; the `Clock`'s acquisition joins every column if `records/author-calls.md:754` rules it a crossing | DEFERRED(`native-protocol/N3`), DEFERRED(`shrednet/SN43`); the acquisition is `records/author-calls.md:754`, unreviewed, already carried by `SN13` decision 17 | `SN13` decisions 15, 17, 18 (`:376`, `:378`, `:379`) |
| 7 | `tether-protocol` lists, from its first build, only the crossings its imports' defs name, and no establishment crossing; no clause lists `nb-sock-connect-in`; `E403`'s build adds `SN29`'s start, finish and `csock-close`, `N3`'s listen, `sock-accept` and `lsock-close` to `tether-protocol`, start, finish and `N3`'s listen to `connection-protocol`, and `tether.chiral` to both files' imports. ⚑ *Said until 2026-11-22: "`tether-protocol` lists `nb-sock-connect-in` from its first build though no module names it until `SN29` lands"; `SN29` decision 13 moved the column (SN-39)* | RESOLVED; the establishment set DEFERRED(`E403`) | establishment belongs to the kind (`SN13` decision 5, `:366`), and the kind's module is `E403`'s, built after this element and `N3` (`docs/arcs/parts/shrednet-SN29.md:305`, `:365`, `:377-379`); a clause names only declared crossings; `SN13` decision 12 (`:373`); `SN7` decision 23 (`:392`) |
| 8 | the stream establishment module is `stream-link.chiral`, four defs answering links into the table, generic in `B` | RESOLVED | §4's module paragraph; `SN13`'s split (`:353`); `E357` SPEC row H (`:82`); names `git grep -w` free at `1c85fcd5`, each from words the tree holds (stream, link, listen, accept, connect, listener, close), none a reserved bare word |
| 9 | a stream link's socket is a pathname `Str`, as `sock-connect` and `sock-listen` take it; the typed socket value, an endpoint's address, replaces it when it lands | DEFERRED(`shrednet/SN40`) | `SN6`'s ruling (`docs/arcs/shrednet-arc.md:174`); `SN40` (`:208`), open, holds the socket as a part |
| 10 | a program that crosses more than its protocol declares its own form and imports the kind modules, never the protocol file: a second form narrows, so a protocol file beside a wider form refuses the extra crossings | RESOLVED, carried | `SN13` decision 13 (`:374`); T3; `compile-front.chiral:413-420`. Nesting one set in another is `canvas/G3`'s (`docs/arcs/canvas-arc.md:76`) |
| 11 | the protocol value a connection carries (`SN40`'s field), a rule's protocol (`SN27`) and priority classes (`SN46`) are other rows'; each names one of these four forms | DEFERRED(`shrednet/SN40`), DEFERRED(`shrednet/SN27`), DEFERRED(`shrednet/SN46`) | `docs/arcs/shrednet-arc.md:195`, `:208`, `:214`; `SN13` items 5, 6 |
| 12 | `SN15`'s narrowing gate is this element's: the refusals per protocol beside accept twins, a drop-one census of each form through `E261`, the union census, each list read from its protocol file; no drop-one row is pinned, every listed crossing named by a def the form imports (decision 7); `E403` re-pins the census for `tether-protocol` and `connection-protocol` at its build. ⚑ *Said until 2026-11-22: the drop-one rows for `nb-sock-connect-in` in `tether-protocol` and `connection-protocol` pinned admitted until `SN29`'s module lands (SN-39).* ⚑ *Said until 2026-11-22: "`SN15`'s census of each form against what its modules name reads the tether column's establishment crossings against `SN29`'s module, and until it lands against the column", DEFERRED(`shrednet/SN15`); `SN15`'s design folds that row into `E379`* | RESOLVED; the two forms' re-pin DEFERRED(`E403`) | decision 7; `SN15` decisions 1, 2, 3, 6 (`docs/arcs/parts/shrednet-SN15.md`); `SN13` item 3 (`:397-405`) |

### What the call fixes for other rows

1. **`SN15`:** folded into this element's gate (decision 12); its fixtures import these files, its refusals are `SN13`'s item 3
   list and three more (`SN15` decision 4), and its census has no exception (decision 12).
2. **`SN29` (`E403`):** its establishment module joins `tether-protocol`'s and
   `connection-protocol`'s imports, and its two crossings, `N3`'s listen, `sock-accept` and `lsock-close` their clauses as decision 7 states, an edit to two of this row's files at `E403`'s build.
3. **`canvas/G3`:** five `.chiral` files of `.profile` shape wait on its move.
4. **The arc's row text** (`docs/arcs/shrednet-arc.md:182`): *"one module per
   kind"* reads as `SN13`'s split, with this row's share the stream
   establishment module. Clerical, the session's (`SN13` residue 3).

## The position

This row adds no crossing. `stream-link.chiral` hands a path and a listener to
four existing crossings and takes back what they answer. That is
[[banks/attack-position]] Shard 7, the crossing, swept 2026-11-08
(`docs/banks/attack-position.md:224-258`). Every class of the shard follows,
with today's state and how this design holds it.

| class | CWE | held by |
|---|---|---|
| the kernel writes past its cell | 787, 120 | not reached: `stream-link` passes no out-buffer; `M16` |
| the kernel writes a cell held immutable | 471 | not reached, the same |
| an extern declared at a type the routine does not have | 686, 843 | not reached: no extern added; `E262`, `N70` for the four used |
| a handle forged from an integer | 822, 843 | type: `Sock` and `LSock` are linear porttypes (`sock.port:19-20`), made only by the crossings under `E262`'s atom pin |
| an argument truncated at the crossing | 197, 681 | not reached: the one operand is a path |
| a string without its terminator, or with an interior NUL | 170, 158 | `E338`'s guard on both `sock-connect` and `sock-listen`: 1 to 107 bytes, no NUL, refused before a socket opens (`sys.chiral:1166-1173`) |
| an error code read as a value | 393, 252 | type: `ConnR`, `LisR` and `AccR` carry errors as arms (`sock.port:31-48`); each def answers the arm as a result, never a sentinel |
| a double fetch from shared memory | 367 | not reached: no pool |
| a call the effect row did not grant | 862 | `E261` under the four forms; the narrowing itself (`SN13` §The position) |
| a far-side routine building the wrong tag | 843 | `lowering-and-emit/LE41`, unchanged here |
| a socket file left on disk after its listener ends | 459 | `sys-face/SF5`: a stale path is `lis-err`, answered by `stream-link-listen` unchanged (FD-206's `EADDRINUSE`); removal is `sys-face/SF19` (`E149`) |
| a socket name with no access control (abstract namespace) | 284 | `E338`'s guard refuses a leading NUL, so every stream listener is a pathname whose file permission gates who connects |
| one failed accept ends the listener | 400 | construction: `stream-link-accept` answers the `LSock` on every arm, as `acc-err` hands it back (`sock.port:31-35`) |
| an error arm consuming a handle without closing it | 772, 775 | type: the `LSock`, every accepted `Sock` and the table are linear, so a def that drops one fails to load; `PRB-228`'s `send-err` and `recv-err` are not called here |
| the `SN3` receive classes (`MSG_CTRUNC`, extra descriptors, descriptors with no data, inheritance across `exec`, whole-flag compares, `SCM_PIDFD`, a descriptor of the wrong kind) | 772, 775, 770, 400, 403, 393, 843 | not reached: no descriptor crosses in `stream-link`; `E339` and `pool-bus.chiral` |
| the sender's descriptor left open after a send | 775 | not reached; `E199` |
| the `SN4` pool classes (a shrink after map, check before seal, a punched hole, a peer-chosen size, a late seal, a memfd across `exec`) | 367, 400, 770, 403 | not reached; `E349` |
| a peer-written offset driving a fatal bounds check | 617, 400 | not reached; `memory-discipline/M15` |

**A class the shard lacks.** A local peer opening stream links without bound,
each accept adding a link to the table (CWE 770). Held: who can connect is
gated by the socket file's permission (the abstract-namespace row above);
each accepted link holds one descriptor, so the process's descriptor limit
bounds the count; `accept4` at that limit fails `EMFILE` (`LXACCEPT2:215-216`,
pinned under FD-206), and `E338` answers every negative return as `acc-err`
with the listener intact (`lib/lowering/tal/sys.chiral:1384-1397`); and
`stream-link-accept` takes one connection per call, so the program sets the
pace. Named limit: no cap on the table's links exists, so a peer allowed to
connect can bring the process to its descriptor limit, where every other open
fails too, until the program stops accepting or closes links. Appended to
Shard 7 by this design's audit, 2026-11-22. ⚑ *2026-11-22, SN-39: each accepted link takes its id from the local range (decision 8's module table), so a peer cycling connects spends no id another node's route can name (`docs/arcs/parts/shrednet-SN18.md:378`).*

## 6. The mint packet

- **Elements:** one. The forms' clauses are what the modules name, and the
  stream column is what `stream-link.chiral` and `sock-link.chiral` name
  together, so the module and the forms constrain each other.
- **Band:** `UNASSIGNED`; the arc holds no reserved block
  (`docs/arcs/shrednet-arc.md:16-19`).
- **Catalog row:**
  `| E<NN> | **The shrednet protocols: four (profile …) forms over shrednet/SN13's columns, one shared target, and the stream establishment module.** lib/protocol/shrednet/: stream-protocol.chiral, tether-protocol.chiral, pool-bus-protocol.chiral and connection-protocol.chiral, each one (profile <kind>-protocol (ports …) (target base-connection)) whose ports are SN13's column (docs/arcs/parts/shrednet-SN13.md:329-337), importing base-connection, sock-link, the kind's modules and the .port files its column names; base-connection.chiral, one (target base-connection …) whose rows are connection-open, connection-put, connection-hear and connection-close at E357's types; stream-link.chiral, generic in the table's indices and buses type: stream-link-listen (sock-listen), stream-link-accept (sock-accept then node-link-stream, the LSock and the table on every arm), stream-link-connect (sock-connect then node-link-stream, the table on every arm), stream-listener-close (lsock-close). Each protocol file meets .profile's structural test, its move to .profile waiting on canvas/G3; the form keeps E261's (profile …) spelling (SN40, SN41); tether-protocol listing no establishment crossing and nb-sock-connect-in in no clause, E403 adding SN29's two crossings, N3's listen, sock-accept, lsock-close and tether.chiral; N3's, SN43's and TI2's crossings join their columns when they land. Gate: each file loads; a stream round trip under stream-protocol over a pathname socket, listen, connect, accept, put, step, hear, byte-equal; tether-protocol and pool-bus-protocol fixtures compile; each target row bound to its def at the row's type; a heads census (protocol files import and profile only, the target file import and target only) and a crossing census of stream-link | primitive | OpenBSD pledge(2) promise sets, unpinned; FD-65's requirement sets; unix(7) pathname sockets, FD-206 | internal | requirement 2 of the shrednet arc: each kind of sending a protocol narrowing the base connection; one target across four port sets is the author's "narrow without losing features" in the form's terms (shrednet/SN14, probes T1 to T5) | SH |`
- **Ledger row:**
  `| E<NN> | shrednet-protocol | design | the shrednet protocols: stream-protocol, tether-protocol, pool-bus-protocol, connection-protocol as (profile …) forms over SN13's columns in lib/protocol/shrednet/<kind>-protocol.chiral; the target base-connection in base-connection.chiral; stream-link-listen, stream-link-accept, stream-link-connect, stream-listener-close in stream-link.chiral | SH |`
- **Size:** eleven to thirteen files, about 420 lines. Four protocol files of
  about 12 lines each and a target file of about 20 (`SN13`'s estimate,
  `:431-437`, and `prog/demo/profile-duo.chiral`'s 15 lines); `stream-link`
  about 80 lines (`SN13`'s estimate); a gate script of about 150 lines on
  Phase 4's `check` form (`tools/test/profile-target.sh:48-60`) with about 120
  lines of fixtures (the round trip about 70, the two compile fixtures and
  the row-binding fixture about 50); one `run-tests.sh` line.
- **Build order:** after `E357`, so after everything `E357` waits on (`E357`
  SPEC row T, `:94`), `clock/TI2` included. ⚑ *2026-11-22: and after `E261`'s charge stops reading a row of region entries and row variables as a crossing (decision 5).*
- **Mutants for the SPEC:** `stream-link-accept` dropping the `LSock` on
  `acc-err` (refused at load); the round trip with the accepted `Sock` never
  added to the table (hear answers none, red); a protocol file gaining a
  `def` (the heads census red); a target row at a type its def lacks (the
  row-binding fixture red).
- **Related:** [[arcs/shrednet-arc]], [[banks/profile]], `shrednet/SN13`,
  `shrednet/SN15`, `shrednet/SN29`, `canvas/G3`, `ownership-and-trust/O17`.

Every `E#` named is minted: `E127`, `E129`, `E149`, `E199`, `E261`, `E262`,
`E338`, `E339`, `E342`, `E349`, `E356`, `E357`. Every roster row named exists:
`SN6`, `SN13`, `SN15`, `SN27`, `SN29`, `SN40`, `SN43`, `SN46` in
`docs/arcs/shrednet-arc.md`; `canvas/G3`; `ownership-and-trust/O17`;
`native-protocol/N3`; `clock/TI2`; `sys-face/SF5`, `SF19`;
`memory-discipline/M15`, `M16`; `lowering-and-emit/LE41`.

### Residue for the orchestrating session

This run wrote only this file and moved the roster row to `designed` through
`pack.py --start`.

1. **The arc's row text** at `docs/arcs/shrednet-arc.md:182`, against `SN13`'s
   split (item 4 above), clerical; the audit returned the exact text to the
   session.
2. **Owed research:** `pledge(2)` stays `SN13`'s. `accept(2)`'s `EMFILE` was
   found pinned at the audit (`LXACCEPT2:215-216`, FD-206's pins).
3. **The register:** the class *"a local peer opening links without bound"*
   (CWE 770) was absent from [[banks/attack-position]] Shard 7 and from
   [[bug-classes]]; the audit appended it at the end of Shard 7's table.
4. **`E261`'s charge** (decision 5's ⚑, 2026-11-22): an extern whose stored
   row holds only region entries and row variables is no crossing to the gate.
   No row holds the change. It is `E261`'s lane, `syscall-custody`, beside
   `SC6`, whose census left these externs unread
   (`docs/arcs/parts/syscall-custody-SC6.md:128-133`); H6's port check reads
   the same predicate (`docs/arcs/parts/syscall-custody-SC6.md:67`, `:70`), and the lowering's projection and its
   family keys stay as they are. `E357`'s X5 fixture, a stream root over the
   codec under the stream column, meets the same refusal (`E379` SPEC §2 row
   C). Opening the row is the session's.

## 7. Revisit SN-39, 2026-11-22: two link ranges, the table's parameters, and the tether's own crossings

Triggers: `E357`'s SN-33 (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md`
§15, `:1443-1542`), which gives the stream and tether makers a `(slot Bool)`
first over two counters; `E357`'s SN-27 (§11, `:1023-1154`), which types the
table `l p B r v k g` and keeps the `hop-table` constructor in `E357`'s three
modules under C3; `SN40`'s residue 6 (`docs/arcs/parts/shrednet-SN40.md:430-432`),
which gives `connection-open` its parts; and `SN29` decision 13
(`docs/arcs/parts/shrednet-SN29.md:305`), minted `E403`, which re-points the
tether column. Verdict **AMEND**. Shape A, the files, the module's four defs,
decisions 1 to 6 and 8 to 11, and the position hold.

**What moved, in place with 422 lines held through `:422`:** the makers'
paragraph `:127`; the `nb-sock-connect-in` row `:137`; the module paragraph
`:278` and table `:283-284`; decisions 7 `:306` and 12 `:311`; items 1 and 2
of what the call fixes `:316-318`; the class of a local peer opening links
`:364`; the mint packet's catalog row `:374`.

- **The ranges.** `stream-link-connect` dials, so its link takes the slot range
  (`slot` `true`). `stream-link-accept` takes a stranger's link, so it takes the
  local range (`slot` `false`), as `SN18` decision 11 requires of every
  accepted link (`docs/arcs/parts/shrednet-SN18.md:378`, residue 5 at
  `:1038-1039`).
- **The parameters.** The module's defs carry `r v k g` beside `B` and case no
  table, so C3 holds over this element's files. The target's rows are copied
  from the landed heads, `connection-open`'s three new arguments among them.
  These are SPEC text, written in `E379`'s SPEC §6.
- **The tether column.** `E403` builds after this element and after `N3`
  (`docs/arcs/parts/shrednet-SN29.md:377-379`) and edits both protocol files
  (`:365`). At this element's build, start, finish and `N3`'s listen are
  undeclared, and `sock-accept` and `lsock-close` are named by no module
  `tether-protocol` imports. So decision 7 lists no establishment crossing in
  `tether-protocol`, and `nb-sock-connect-in` in no clause; `E403` adds the five
  (three to `connection-protocol`) with `tether.chiral`. Decision 12's census
  then has no pinned exception. Listing `sock-accept` and `lsock-close` now was
  weighed and refused: it would pin two admitted drop-one rows in place of the
  one it retires, and admit nothing a tether program could use before
  `E403`.

**Prior art.** SN-32's: Tor's circuit ids split by who opened the channel
(`TORCREATE:77`) and QUIC's rising connection ids (`RFC9000:1345`), under FD-53
(`records/findings.md:1403`). FD-65 (`:2114`) carries the narrowing set. No new
fork arises; `pledge(2)` stays `SN13`'s owed research.

**Residue.** `SN13`'s sets table still puts `nb-sock-connect-in` in the tether
and connection columns (`docs/arcs/parts/shrednet-SN13.md:334`). Decision 9's
pathname deferral is answered by `SN40` decision 8, its residue 2
(`docs/arcs/parts/shrednet-SN40.md:420-421`), not taken here. The roster row
stays `specced`. A `pipeline-audit` DESIGN re-audit of decisions 7 and 12 is
owed.

## 8. Revisit SN-47, 2026-11-22: `sock-poll` among `E356`'s crossings

⚑ §2 named `E356`'s three crossings as `sock-send-some`, `sock-recv-some` and
`sock-fd-number` (`:139-140`). `records/author-calls.md:755`, ruled (b) on
2026-11-22, and `E356`'s revisit SN-43 put `sock-poll` over `PollSocks` and
`PollLSocks` in `sock-fd-number`'s place (E356 SPEC `:695`, §6); `:140` reads
`sock-poll`. `SN13`'s columns follow (`docs/arcs/parts/shrednet-SN13.md`
§7): `sock-poll` in every set, `nb-poll` in none.

The stream establishment module holds: `stream-listener-close` is
`lsock-close` (`:285`) and its defs name exactly its four crossings. SN-44's
`hop-table-step` hands a stream program's lent `PollLSocks` back, and the
program ends it by `lsock-close`, which `stream-protocol` lists; the `Sock`
link module names no `LSock` crossing (E357 SPEC §16). Every decision holds;
the status stays `draft` and the roster row `specced`.
