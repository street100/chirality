---
element: E379
slug: shrednet-protocols-four-profile-forms
title: "**The shrednet protocols: four (profile …) forms over shrednet/SN13's columns, one shared target, and the stream establishment module**"
design: arcs/parts/shrednet-SN14.md
status: blocked
updated: 2026-11-22
---

# E379 SPEC: **The shrednet protocols: four (profile …) forms over shrednet/SN13's columns, one shared target, and the stream establishment module**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN14.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

> **Blocked at §2 row C.** Every protocol's composite loads `parcel.chiral`
> through `hop-table.chiral`, and the codec text `E354` and `E358` specify names
> six region externs of `lib/memory/buf.chiral` that `E261` charges as
> crossings. A form whose `(ports …)` clause is `SN13`'s column exactly, design
> decision 5, is refused at check. This is a `revisit` on
> `docs/arcs/parts/shrednet-SN14.md` (and `SN13` decision 3 under it), with this
> run as the trigger. The rest of the SPEC is written so that a re-run after the
> revisit patches the clauses alone.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/` holds `base-connection.chiral`
  (one `(target base-connection …)` whose four rows are `connection-open`,
  `connection-put`, `connection-hear` and `connection-close` at `E357`'s landed
  types), `stream-link.chiral` (`stream-link-listen`, `stream-link-accept`,
  `stream-link-connect`, `stream-listener-close`, generic in the table's
  `buses` type) and the four protocol files `stream-protocol.chiral`,
  `tether-protocol.chiral`, `pool-bus-protocol.chiral` and
  `connection-protocol.chiral`, each one `(profile <kind>-protocol (ports …)
  (target base-connection))`. A program opts into a protocol by importing its
  file. A stream link is opened and accepted over a pathname unix socket under
  `stream-protocol`, a parcel put on one end is heard byte-equal at the other,
  and Phase 173 reads its rows green and each run mutant at its pinned red set.
- **Chosen shape:** Shape A (design §5, `docs/arcs/parts/shrednet-SN14.md:251-257`):
  one shared target named by all four forms, with the three settled items of
  §4 (`:179-200`) and the establishment module answering links (`:243-249`).
  The files are the design's table (`:259-271`), the module its table
  (`:273-294`), the decisions its table (`:296-311`).
- **Non-goals:** the protocol mutants, the union census and the per-form
  census (`shrednet/SN15`); the tether's establishment module (`shrednet/SN29`);
  the `.profile` move and opting in by the build (`canvas/G3`); a target row
  judged against its provider (`ownership-and-trust/O17`); the protocol value a
  connection carries (`shrednet/SN40`), a rule's protocol (`shrednet/SN27`),
  priority classes (`shrednet/SN46`); `N3`'s and `SN43`'s crossings. No
  `lib/typing/` change and no compiler generation: every file is a leaf.

## 2. What the code forces

Read 2026-11-22 at `47d7d13a`. Probes ran on the promoted `bin/chirality-bin`
(sha256 prefix `7aa1941e`) under `tools/contain/contain.sh -m 1024`, sources
in `/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/e379-spec/`,
outside the tree, each blob resolved by `chirality_blob_file "<overlay>:lib:prog"`.
The overlay is the `E357` SPEC run's (its `E341`, `E351`, `E354` plus `E358`
texts and its `beat.chiral` stand-in), with its probe-sized `hop-table.chiral`
extended to `E357` SPEC step 1's face where this element reads it:
`NodeLinkPlan`, `NodeLinkMade` with its fourth parameter and
`node-link-refused` (row H), `Connection`, the four result sums cut to two
arms each, and `connection-open`, `connection-put`, `connection-hear`,
`connection-close` at the step's types with stub bodies; a `sock-link.chiral`
stand-in holding a close that names `sock-close` alone; and this SPEC's
`stream-link.chiral`, `base-connection.chiral` and two protocol files.
**Measured, unpinned.**

| # | form | result |
|---|---|---|
| P1 | `base-connection.chiral`: `(target base-connection …)`, four rows at the stand-in's types, generic in `(0 B (type 0))`, `(0 c CryptoForm)`, `(w n I64) (w h I64)`, a `(Route I64)`, the table at `(1 x (HopTable node-link-crypto-form parcel-crypto-form B))` | loads, a root importing it exits 7 |
| P2 | four defs, each `(def <name> <row's type> <def>)` binding a row's type to its def | loads, exit 42 |
| P2m | P2 with `connection-hear`'s row gaining an `I64` parameter; P2m2 with `connection-open`'s `(Route I64)` read as `(List I64)` | each `load: type mismatch` |
| R1 | a root importing `stream-protocol` alone, its clause `SN13`'s stream column as declared today (`sock-close nb-poll sock-connect sock-listen sock-accept lsock-close`): `stream-link-listen` on `e379.sock`, `stream-link-connect` into a table at `Unit`, `stream-link-accept`, the listener closed, the table closed | `profile (ports): def onward-make names crossing seal-arr outside the port set of profile stream-protocol` |
| R1b | R1's clause plus `seal-arr` | `… def onward-make names crossing buf-new …` |
| R1c | R1's clause plus `seal-arr seal-bytes buf-new buf-put bbuf-new bbuf-put` | runs, exit 12: the connect's link id 1, the accept's id 2, every handle closed |
| P3 | `stream-link-accept`'s `acc-err` arm answering an arm that holds no `LSock` | `load: field binder usage mismatch` |
| P5 | `tether-protocol.chiral` listing `nb-sock-connect-in` (with R1c's six), no def naming it; a root importing it alone | runs, exit 42 |
| P6 | a root importing `stream-protocol` (R1c's clause) with a def naming `nb-sock-connect-in` | `profile (ports): def reach names crossing nb-sock-connect-in outside the port set of profile stream-protocol` |
| P7 | a root importing both `stream-protocol` and `tether-protocol` | `… def stream-listener-close names crossing lsock-close outside the port set of profile tether-protocol` |
| P8 | `runtime/poll` loaded under `(ports nb-poll sock-close)` | runs, exit 42 |
| P9 | R1c with `base-connection.chiral` importing `protocol/shrednet/hop-table` alone | runs, exit 12 |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. the target's rows, decisions 2 and 3 (`:301-302`) | rows at `E357`'s landed types, written from the landed face; a fixture binding each row to its def | a row's type is elaborated in the empty scope and must be a type (`lib/surface/parse.chiral:883-918`); rows generic in `B`, erased in `c` and at `w` in `n` and `h` elaborate (P1); a def annotated at a row's type over the def's name loads, and a drifted row is refused (P2, P2m, P2m2) | agrees. **Constrains:** the rows are copied verbatim from the landed heads of `hop-table.chiral` at step 0, since `E357` is unbuilt and its SPEC spells the result sums' parameters but not every head; the binding fixture is the guard that keeps them equal (decision 3) |
| B. the target file's imports, the design's file table (`:263`) | `protocol/shrednet/hop-table` alone | names are reached through transitive imports (P9); `connection-open` takes a `(Route I64)` (`docs/arcs/parts/shrednet-SN7.md:337`), and `E357` SPEC step 1's import list names no `prelude/route` (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:176-178`) | agrees, with one condition: `base-connection.chiral` adds `(import "prelude/route")` only if the landed `hop-table.chiral` does not reach it. Reported to the session for `E357`'s audit (§5) |
| **C. the clauses, decision 5 (`:304`), `SN13` decisions 3 and 18 (`docs/arcs/parts/shrednet-SN13.md:364`, `:379`)** | each `(ports …)` clause is `SN13`'s column exactly (`:329-337`); parcel and ask-and-give name no crossing, so they collapse into every protocol | `port-gate` judges the body of every global the composite loads (`lib/typing/port-gate.chiral:104-117`, over `sig-globals`), and a prim is named as a crossing when `sig-prim-crosses` holds (`:57`; `lib/typing/kernel.chiral:414-415`), which is `ty-crosses` of its type (`:332-336`): an arrow whose row has any entry or any variable crosses (`lib/typing/effect-row.chiral:76-82`). The region externs `buf-new`, `buf-put` (`(row (st s))`), `bbuf-new`, `bbuf-put` and the seals `seal-arr`, `seal-bytes` (`(row e)`) are such arrows (`lib/memory/buf.chiral:41-42`, `:59-60`, `:67-68`). The codec names all six: `E354`'s header build inside `seal-arr` (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:65`, `:287`, `:293`, `:314`) and `E358`'s `onward-make` (`docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:176`, `:262`). Every protocol file imports `base-connection`, which imports `hop-table`, which imports `parcel` | **refuses.** R1 is refused under the stream column; R1c runs with the six added. No form at `SN13`'s column admits a program that loads the parcel codec, so no protocol admits any program. See Refusals. ⚑ *Settled 2026-11-22 by revisit SN-12 (`records/shrednet.md`), reading 2: the six are no crossings and no column gains them; each clause stays `SN13`'s column (`docs/arcs/parts/shrednet-SN14.md:304`, `docs/arcs/parts/shrednet-SN13.md:364`), and this element builds after `E261`'s charge reads an extern whose row holds only region entries and row variables as no crossing, a change in `E261`'s lane that no row holds yet (`docs/arcs/parts/shrednet-SN14.md` residue 4). The re-run adds it to step 0 and row O* |
| D. the establishment module, decision 8 (`:307`), the module table (`:280-285`) | four defs answering links into the table, generic in `B`, the `LSock` and the table on every arm of the accept; *"if `node-link-stream` gains a refusal arm … these defs hand the `Sock` back on it"* (`:293-294`) | `E357` row H gives `node-link-stream` the refusal `node-link-refused (1 back H) (1 t …)` with `H` the `Sock` (`E357` SPEC `:97`); the crossings answer `LisR`, `ConnR`, `AccR` (`lib/ports/sock.port:31-48`, `:63`, `:73-75`); R1c runs the four defs at `Unit`; P3 refuses an accept that loses the `LSock` | agrees. **Constrains:** each result sum gains a refused arm handing the `Sock` back: `StreamLinkAcceptR ((l CryptoForm) (p CryptoForm) (B (type 0)))` with `stream-link-accepted (id I64) (1 ls LSock) (1 t …)`, `stream-link-accept-err (msg Str) (1 ls LSock) (1 t …)`, `stream-link-accept-refused (1 s Sock) (1 ls LSock) (1 t …)`; `StreamLinkConnectR` with `stream-link-connected (id I64) (1 t …)`, `stream-link-connect-err (msg Str) (1 t …)`, `stream-link-connect-refused (1 s Sock) (1 t …)`. `stream-link-listen` answers `sock-listen`'s `LisR` as it is, and `stream-listener-close` is `lsock-close`. The module crosses, so it carries no `(module …)` form (`E357` row C) |
| E. the linear forms in `stream-link.chiral` | none | a linear field binder consumed under a `do` or inside an ω constructor field fails `load: field binder usage mismatch`, measured on this run's close stand-in (the `E357` SPEC's row O); a `case` on `B` is refused, `B` being no data | **constrains:** a `Unit` result is sequenced by `(case … ((unit) …))`; no def here cases `buses`; the defs thread the table through every arm |
| F. the heads, the file table (`:261-268`), decision 4 (`:303`) | protocol files `import` and one `profile`; the target file `import` and one `target`; `.profile`'s structural test (`MAP.md:12`) | R1c, P5 and P9 load files of exactly those heads; a protocol file whose target is imported from another module is admitted (the design's T1, T2) | agrees |
| G. opting in, decisions 10 and 11 (`:309`; `SN13` `:372`, `:374`) | a program opts in by importing the file; a second form narrows | P6 refuses a reach outside the imported form; P7 refuses a root importing two protocol files, the intersection (`lib/lowering/compile-front.chiral:413-420`) | agrees: decision 10 as measured |
| H. `nb-sock-connect-in` in the tether column, decision 7 (`:306`) | listed with no module naming it until `SN29` | a clause names declared crossings (`lib/surface/parse.chiral:1011-1026`); `port-gate` reads only what defs name, so an unnamed member admits (P5) | agrees. **Constrains:** `tether-protocol.chiral` imports `ports/sock` for the name |
| I. the round trip, the catalog row's gate | listen, connect, accept, put, step, hear, byte-equal under `stream-protocol` | `write-fd`, `put` and `exit` are in no column (`SN13` `:344-345`), so a root under the form prints nothing; the entry's `I64` is the exit status (`lib/lowering/compile-front.chiral:531-545`, `E270`); `hop-table-step` takes the clock porttype `clock/TI2` lands (`E357` row J), and how a `Clock` is obtained is `records/author-calls.md:754`, unreviewed, carried by `SN13` decision 17 and design decision 6 | **constrains:** the round trip's subject judges in-process and answers one exit code per outcome; the front end compares it. Its clock comes by whatever `:754` rules: under its (a) or (c) the acquisition crossing is in every column (decision 6), under (b) the entry receives it. Step 0 reads which |
| J. the column's other crossings, decision 5 | `E356`'s three and `TI2`'s read present when this builds | `records/author-calls.md:755`, ruled 2026-11-22 (b): *"the table holds the handles and no descriptor integer leaves the TAL floor"*; `sock-fd-number` is in every `SN13` column and in `E357` row I | **constrains:** each clause takes its spellings from the `.port` files `E356` and `TI2` land. A column member they do not land (as `:755` may do to `sock-fd-number`) is input to the same revisit as row C, and step 0 stops on it |
| K. names, `E342` (`docs/arcs/parts/shrednet-SN41.md:269-270`) | the design's names free (decision 8, `:307`); `base-connection` free (decision 2) | re-grepped at `47d7d13a` with `git grep -w` over `.chiral`, `.prog`, `.port`, `.sh`, `.profile`, `.manifest`: the module, target and profile names, the four defs, and this SPEC's `StreamLinkAcceptR`, `stream-link-accepted`, `stream-link-accept-err`, `stream-link-accept-refused`, `StreamLinkConnectR`, `stream-link-connected`, `stream-link-connect-err`, `stream-link-connect-refused` have no site; no component is a reserved component word and no name a reserved bare word | agrees. The arms take their type's prefix as `E357`'s do (`connection-opened`, `node-link-refused`). Subject prefix `spt-`, judge prefix `gsp-`, both free; the profile and target names are subject names under `SN41` decision 5, so every fixture's own profile and target take `spt-` |
| L. `E341`'s walk and the bounds census | none | a constant naming `insecure` outside `lib/protocol/shrednet/` is a site (`E347` SPEC `:72`); every `bslice` and `str-sub` carries a verdict (`records/bounds-census.md:3-8`) | **constrains:** fixtures name indices through `node-link-crypto-form` and `parcel-crypto-form`; no `bslice` or `str-sub` in the files, subjects or judge |
| M. the gate's form, design size (`:377-383`) | a shell script on Phase 4's `check` form (`tools/test/profile-target.sh:48-60`) | the shrednet gates are a native judge on `lib/evidence/gate-judge.chiral` built by `judge_build` (`tools/test/judge.sh:1-20`; `E357` SPEC step 5) | **constrains:** a judge `prog/gate-shrednet-protocol.chiral` and a front end `tools/test/shrednet-protocol.sh` on `E357` step 5's pattern; the front end builds and runs, the judge holds every verdict |
| N. the phase number | none | `tools/test/run-tests.sh` runs phases to 165 (`:440-441`); `Phase 1[5-9][0-9]` across `docs/elements/specs/` claims 150 to 172; `Phase 173` occurs nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `lib/`, `prog/` | **constrains:** Phase 173, re-grepped at step 0 |
| O. the build order, design `:384-385` | after `E357` and all it waits on, `clock/TI2` included | `E357` specced, under SPEC audit, unbuilt; its row T orders `E342`, `E341`, `E351`, `E354`, `E358`, `E347`, `E339`, `E349`, `E356`, `clock/TI2` before it (`E357` SPEC `:109`) | **constrains:** this element after `E357`; step 0 checks each |

- **Constraints carried into §3:** rows copied from the landed heads, the
  binding fixture beside them; `prelude/route` in the target file only if the
  landed table does not reach it; the two result sums with their refused
  arms; no `(module …)` in `stream-link.chiral`; `Unit` sequenced by `case`;
  heads as the file table; `ports/sock` imported by every protocol file;
  the round trip judged in-process by exit code, its clock by `:754`'s ruling;
  clause spellings from the landed `.port` files; `spt-` and `gsp-`; no
  `insecure`, `bslice` or `str-sub`; a native judge; Phase 173; row O's order.
- **Refusals:** row C. Design decision 5 fixes each clause as `SN13`'s column
  exactly, and `SN13` decision 3 rests on the parcel naming no crossing
  (`docs/arcs/parts/shrednet-SN13.md:364`). Under `E261` as built, the codec's
  six region externs are crossings, every protocol loads the codec, and a form
  at the column admits no program (R1, R1b). R1c measures the shape running
  once the six are admitted. Choosing how they are admitted is a design
  decision across lanes, so this run does not take it. The revisit on
  `docs/arcs/parts/shrednet-SN14.md`, this run the trigger, has these readings
  before it, none chosen here:
  1. every column gains the six (`seal-arr`, `seal-bytes`, `buf-new`,
     `buf-put`, `bbuf-new`, `bbuf-put`), each protocol file importing
     `memory/buf`; `SN13`'s columns and decision 12's census (a form's set is
     what the kind modules' defs name) then admit names the codec's defs name,
     and `SN15`'s census moves with them;
  2. `E261` stops charging an extern whose row holds only region entries, or
     a row variable a seal binds; that is a `lib/typing/` change in `E261`'s
     lane, and it is the reading `records/author-calls.md:745`'s reconcile
     took of `docs/decisions/decision-effect-facets.md:216-217` (*"a region
     touch crosses no port and is handed down by no profile"*, which that row
     marks an inference from the note);
  3. the codec names none of them, a revisit of `E354` and `E358`'s settled
     header build.
  `E357`'s X5 fixture (`E357` SPEC `:404-406`), a stream root over
  `hop-table.chiral` and `sock-link.chiral` under the stream column, meets
  the same refusal, so the revisit touches `E357`'s SPEC too.

**Prior art.** The design's pins stand: FD-65 (`records/findings.md:2114`) for
authority as a required set, narrowed by a smaller one, and FD-206
(`:6049`) for the pathname bind and `accept`. This stage's fork is whether a
narrowing set charges the effects a library performs on its own local state.
Koka removes a heap's effects from the row when the heap does not escape:
`run`'s type at `KOKATYPESKK:386` discharges `alloc<h>,read<h>,write<h>`, and
`isolate` drops them when `h` is not free (`KOKAINFERMON:262`), both pinned in
FD-143 (`records/findings.md:4594`, `:4616`). That is reading 2's shape, and it
is evidence for the revisit, not a choice. OpenBSD's `pledge(2)` promise sets,
whose memory calls sit in a base promise, stay `SN13`'s owed research; queries
of `records/findings.md` for `pledge`, `capsicum` and `seccomp` match only
FD-65's Capsicum rows (`:2679`, `:2734`), which say nothing on memory.

## 3. Change plan (ordered, commit-sized)

### Step 0: the base check (writes nothing)

- **Change:** at the build's HEAD confirm, each by a named anchor: the revisit
  of row C landed in `docs/arcs/parts/shrednet-SN14.md`, naming each clause;
  `E357` built, `lib/protocol/shrednet/hop-table.chiral` holding
  `connection-open`, `connection-put`, `connection-hear`, `connection-close`,
  `node-link-stream` with `node-link-refused`, `NodeLinkPlan` and
  `node-link-plan-local`, `sock-link.chiral` holding `hop-table-step`,
  `hop-table-wake` and `hop-table-close`, `pool-bus.chiral` holding its four
  defs, `run_phase 159` in `tools/test/run-tests.sh`; in `lib/ports/` every
  member of each settled clause, each lowered (its `crossing-wraps` row);
  `clock/TI2`'s read named with its porttype; how `:754` ruled. Copy each
  target row's type from the landed head of its def. Re-grep `Phase 173`,
  `run_phase 173`, row K's names, `spt-` and `gsp-`; confirm the six files,
  `tools/test/samples/e379/`, `prog/gate-shrednet-protocol.chiral` and
  `tools/test/shrednet-protocol.sh` absent. Any miss stops the run and returns
  to the session.
- **Size:** none.

### Step 1: the target and the establishment module

- **Target:** `lib/protocol/shrednet/base-connection.chiral`,
  `lib/protocol/shrednet/stream-link.chiral`, both new; `MAP.md`, `E357`'s
  line for the shrednet modules extended to name these two and the four
  protocol files.
- **Change:** `base-connection.chiral`: a header naming the element, the
  design, decisions 2 and 3 and `O17`'s deferral; `(import
  "protocol/shrednet/hop-table")` (and `prelude/route` per row B); then
  `(target base-connection (require connection-open <T>) (require
  connection-put <T>) (require connection-hear <T>) (require connection-close
  <T>))`, each `<T>` from step 0. No other head.
  `stream-link.chiral`: a header naming decision 8, `SN13`'s stream
  establishment row (`:353`) and the four crossings; imports `prelude/prelude`,
  `ports/sock`, `protocol/shrednet/crypto-form`, `protocol/shrednet/parcel`,
  `protocol/shrednet/hop-table`; no `(module …)`. Row D's two sums, then:
  - `stream-link-listen (=> Str LisR)`: `sock-listen` of the path.
  - `stream-link-accept (=> (0 B (type 0)) (1 ls LSock) (NodeLinkPlan node-link-crypto-form) (1 t (HopTable node-link-crypto-form parcel-crypto-form B)) (StreamLinkAcceptR node-link-crypto-form parcel-crypto-form B))`:
    `sock-accept`; on `acc-r` the `Sock` to `node-link-stream` with the plan
    and the table, `node-link-made` answering `stream-link-accepted` and
    `node-link-refused` answering `stream-link-accept-refused` with the `Sock`
    back; on `acc-err` `stream-link-accept-err` with the `LSock` and the table.
  - `stream-link-connect (=> (0 B (type 0)) Str (NodeLinkPlan node-link-crypto-form) (1 t (HopTable … B)) (StreamLinkConnectR … B))`:
    `sock-connect`, then as the accept; `conn-err` answers
    `stream-link-connect-err` with the table.
  - `stream-listener-close (=> (1 ls LSock) Unit)`: `lsock-close`.
  Never a `Sock` closed unasked; each arm threads the table.
- **Check:** R1c's root over the base `lib/` with step 0's landed modules, its
  clause the settled stream clause, runs to exit 12.
- **Size:** S, about 25 and 70 lines. Leaves; no generation.

### Step 2: the four protocol files

- **Target:** `lib/protocol/shrednet/stream-protocol.chiral`,
  `tether-protocol.chiral`, `pool-bus-protocol.chiral`,
  `connection-protocol.chiral`, new.
- **Change:** each a header naming the element, decisions 1, 4, 5, 7 and 10,
  `SN13`'s column it carries and `canvas/G3`'s move; imports as the design's
  file table (`:265-268`): `ports/sock` (and `ports/pool`, `ports/fd`,
  `ports/clock` or `TI2`'s port where the clause names their crossings, and
  whatever the revisit's reading adds), `protocol/shrednet/base-connection`,
  `protocol/shrednet/sock-link`, then `stream-link` for stream, pool bus and
  connection, `pool-bus` for pool bus and connection; then one
  `(profile <kind>-protocol (ports <the settled clause>) (target base-connection))`.
  No other head. `tether-protocol` lists `nb-sock-connect-in`; `SN29`'s module
  joins its imports and `connection-protocol`'s when it lands (decision 7).
- **Check:** a root importing each file alone loads.
- **Size:** S, four files of about 12 lines.

### Step 3: the subjects and fixtures

- **Target:** `tools/test/samples/e379/`, new: `spt-round-trip.chiral`,
  `spt-establish.chiral`, `spt-tether.chiral`, `spt-pool-bus.chiral`,
  `spt-connection.chiral`, `spt-bind.chiral`, and the load fixture
  `x1-reach.chiral` with its accept twin `x1-reach-ok.chiral`.
- **Change:** every def and every fixture's own profile and target `spt-`; no
  `extern`, no `insecure`.
  - `spt-round-trip`, importing `stream-protocol` alone (row I): listens on
    the path its front end hands as the one argument it can read without a
    crossing outside the column (a path compiled into the subject by the front
    end's build step, under 108 bytes, `E338`'s guard); connects; accepts;
    `connection-open` on the connect's link with a one-step route, `n` 2048,
    `h` 8; `connection-put` of a payload of a fixed pattern made by
    `payload-make`; `hop-table-step` until `connection-hear` answers or 64
    steps pass; the heard `heard-local-destination`'s payload compared
    byte-equal by `payload-bytes`; the connection closed, the table closed by
    `hop-table-close`, the listener by `stream-listener-close`. Exit 42 on the
    byte-equal hearing, a distinct code per other outcome, pinned at
    implement time.
  - `spt-establish`, under `stream-protocol`: E1 and E2 of §4 as distinct exit
    codes over one run (a connect to a path with no listener; a listen on a
    path already bound; a table started at `next-link` 65535 by the open
    constructor, so `stream-link-connect` answers its refused arm with the
    `Sock`, which the subject closes).
  - `spt-tether`, `spt-pool-bus`, `spt-connection`: each imports its protocol
    file and calls one def of each module the file imports, exit 42.
  - `spt-bind`: P2's form, one `spt-bind-<row>` def per row, importing
    `base-connection` and `hop-table`, exit 42.
  - `x1-reach`: a root importing `stream-protocol` with a def naming
    `nb-sock-connect-in` (P6); the twin drops that def and exits 42.
- **Size:** M, about 160 lines.

### Step 4: the judge, the front end, Phase 173 (one commit)

- **Target:** `prog/gate-shrednet-protocol.chiral` (entry
  `gate-shrednet-protocol-main`), `tools/test/shrednet-protocol.sh`,
  `tools/test/run-tests.sh` one line.
- **Judge:** `E357` step 5's form: a raw entry module importing the preludes,
  `surface/sexp`, `evidence/expect`, `evidence/gate-judge`; no `extern`, no
  `bslice`, no `str-sub`; names `gsp-`. Inputs on stdin: `cc`, `scratch`,
  `source` per file of §1, `subject` per ELF, `fx` per fixture, `mut <M> <src>
  <elf|->` per mutant, `mode full`. Census rows parse the six sources by
  `read-all-str`. Under `mode full` each mutant's source is first checked to
  differ from the base, then its rows run and its whole red set is compared
  with §4's pin. Tally by `gj-tally`.
- **Front end:** `E357` step 5's pattern: contains itself, sources
  `tools/test/judge.sh`, `CHIRALITY_NO_CACHE=1`, builds each subject over
  `lib/` by `judge_build` and each mutant's over a scratch `lib/` through
  `JB_LIB`, every edit refused unless its needle occurs once and the file
  changed. The socket path is a fresh directory under its scratch with a short
  name, removed at exit; one `JUDGE=` line; no `timeout`.
- **`run-tests.sh`:** `run_phase 173 "the shrednet protocols: four forms, one target, the stream establishment module (E379)" shrednet-protocol.sh`,
  the patch cut against the index's copy, staged by `git apply --cached`,
  committed with no pathspec only when the index holds this step's paths alone
  (`E357` step 5).
- **Check:** measure first under `tools/contain/contain.sh` at the 3072 MB
  cap: one base build of each subject, wall clock and peak recorded. Stop and
  report if the full mutant set would pass 300 s.
- **Size:** M. Judge about 300 lines, front end about 120, one line.

### Step 5: the ledger

- **Target:** `docs/elements/ledger.md`, the E379 row.
- **Change:** state `built`, naming Phase 173, its rows, its run mutants and
  step 4's measured cost.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule
> in [[working-discipline]]: build-new, test, promote, generations from the
> same blob until two consecutive agree, a non-empty check before every `cmp`,
> a stop at `C4`. A comment-only edit counts. Steps 1, 2 and 4 touch only
> leaves: nothing the compiler imports reaches `protocol/shrednet/`, so they
> are built and run and owe no generation
> (`docs/definitions/working-discipline.md:23`, `:72`). Nothing is promoted.

## 4. Conformance gate

- **Baseline:** no file of §1, no subject, no judge, no Phase 173.
- **Expected:** Phase 173 green on these rows:
  - **L1** each of the six files loads under a root importing it alone.
  - **RT1** `spt-round-trip` exits 42: listen, connect, accept, open, put,
    step, hear, the payload byte-equal, every handle closed.
  - **E1** a connect to a path with no listener answers
    `stream-link-connect-err` with the table; a listen on a bound path answers
    `lis-err` (FD-206's `EADDRINUSE`); the accept's id differs from the
    connect's.
  - **E2** from a table at `next-link` 65535, `stream-link-connect` answers
    `stream-link-connect-refused` with the `Sock`.
  - **F1** `spt-tether`, **F2** `spt-pool-bus`, **F3** `spt-connection` each
    compile under their form and exit 42.
  - **B1** `spt-bind` loads and exits 42.
  - **X1** `x1-reach` refused naming `nb-sock-connect-in` and `stream-protocol`;
    its twin exits 42.
  - **C1** heads census: each protocol file holds `import` forms and exactly
    one `profile`, its target clause `base-connection`; `base-connection.chiral`
    holds `import` forms and exactly one `target` with the four rows named in
    order; no file of the six but `stream-link.chiral` holds a `def`.
  - **C2** crossing census of `stream-link.chiral`: its defs name exactly
    `sock-listen`, `sock-accept`, `sock-connect`, `lsock-close`.
  - **C3** clause census: each profile's `(ports …)` equals the clause the
    revisit settles for its kind, as a set.
  - **S1** `stream-link.chiral` carries no `(module …)` form.
- **Named phase:** Phase 173, `tools/test/shrednet-protocol.sh`, judge
  `prog/gate-shrednet-protocol.chiral`, subjects under
  `tools/test/samples/e379/`.
- **Mutants, each run** (the design's at `:386-390`, then this SPEC's):

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M1 | `stream-link-accept`'s `acc-err` arm drops the `LSock` | the listener lost on one failed accept | L1, RT1, E1, F2, F3 (refused at load, P3) |
  | M2 | the accepted `Sock` closed and never handed to `node-link-stream`, `stream-link-accepted` answering the table's `next-link` | the peer's parcel has no link to arrive on | RT1 |
  | M3 | a protocol file gains a `def` | a protocol file carrying code | C1 |
  | M4 | a target row at a type its def lacks | the target drifts from `E357`'s face | B1 |
  | M5 | `stream-link-connect` closes the `Sock` on `node-link-stream`'s refusal | a handle closed unasked | E2 |
  | M6 | `stream-protocol` drops `sock-listen` | no stream program can listen | RT1, E1, C3 |
  | M7 | `stream-link.chiral` names `nb-sock-connect-in` in a def | a tether crossing in the stream module | C2, RT1 |
  | M8 | `tether-protocol` names a target other than `base-connection` | one target across four sets broken | C1 |

  A red outside a pin is a finding, never a re-pin without a reason written
  beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 173 green with every
  mutant at its pinned red set, Phase 159 green beside it, and the ledger row
  reads `built`.

## 5. Residue and links

- **Blocked on:** the revisit of row C on
  `docs/arcs/parts/shrednet-SN14.md`, this run the trigger, with `SN13`
  decision 3 and `E357`'s X5 under it; its three readings are §2's. Reading 2
  is `E261`'s lane (`docs/elements/ledger.md:514`). Row J's `:755` question
  goes to the same revisit.
- **For the session, `E357`'s SPEC audit:** X5's accepted fixture loads the
  codec under the stream column and meets row C's refusal; step 1's import
  list names no `prelude/route` though `connection-open` takes a `(Route
  I64)` (row B).
- **Deliberately unbuilt:** the protocol mutants, the union and per-form
  census (`shrednet/SN15`); the tether's establishment module
  (`shrednet/SN29`); the `.profile` move (`canvas/G3`); conformance of a
  composite to its target (`ownership-and-trust/O17`); the protocol a
  connection carries (`shrednet/SN40`); a rule's protocol (`shrednet/SN27`);
  priority classes (`shrednet/SN46`); `N3`'s listener (`native-protocol/N3`);
  `SN43`'s credential read (`shrednet/SN43`); the socket file's removal
  (`sys-face/SF19`, `E149`); the open `hop-table` constructor E2 uses
  (`enforcement/N54`).
- **Owed research:** `pledge(2)`, `SN13`'s; nothing new pinned here.
- **Follow-on:** the revisit, then a `design-to-spec` re-run patching §2 row C,
  §3 step 2's clauses and C3, then `pipeline-audit` at SPEC level, then
  implement after `E357`.
- **Related:** [[arcs/parts/shrednet-SN14]], [[arcs/parts/shrednet-SN13]],
  [[arcs/parts/shrednet-SN7]], [[arcs/shrednet-arc]], [[banks/profile]],
  `E261`, `E338`, `E342`, `E354`, `E357`, `E358`, `clock/TI2`.
