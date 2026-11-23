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

> **Blocked at §2 row C, on `syscall-custody/SC10`.** Every protocol's composite loads `parcel.chiral`
> through `hop-table.chiral`, and the codec text `E354` and `E358` specify names
> six region externs of `lib/memory/buf.chiral` that `E261` charges as
> crossings. A form whose `(ports …)` clause is `SN13`'s column exactly, design
> decision 5, is refused at check. Revisit SN-12 settled it: the six are no crossings, and
> `E261`'s charge stops reading them as one under `SC10` (`docs/arcs/syscall-custody-arc.md:185`, open, unminted).
> The rest of the SPEC is current through revisit SN-40 (§7, `SN15`'s gate, its design audited PASS) and audited at SPEC level (§8); after `SC10` lands
> step 0 confirms it and the status leaves `blocked`.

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
  (`:273-294`), the decisions its table (`:296-311`). `SN15`'s narrowing gate joins §4 by decision 12 (`:311`), §7.
- **Non-goals:** the tether's establishment module and crossings (`E403`,
  `shrednet/SN29`);
  the `.profile` move and opting in by the build (`canvas/G3`); a target row
  judged against its provider (`ownership-and-trust/O17`); the protocol value a
  connection carries (`shrednet/SN40`), a rule's protocol (`shrednet/SN27`),
  priority classes (`shrednet/SN46`); `N3`'s and `SN43`'s crossings. No
  `lib/typing/` change and no compiler generation: every file is a leaf; §7's M14 builds one mutant compiler in scratch, never promoted. ⚑ *Said until 2026-11-22: the protocol mutants, the union census and the per-form census left to `shrednet/SN15`; SN14 decision 12 folds them into §4 (SN-40, §7).*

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
| R1 | a root importing `stream-protocol` alone, its clause `SN13`'s stream column as declared today (`sock-close sock-connect sock-listen sock-accept lsock-close`; ⚑ *listed `nb-poll` until 2026-11-22, which no column holds since SN-44; `E356`'s three, `sock-poll` among them, are undeclared until it lands, and the monotonic read is not listed*): `stream-link-listen` on `e379.sock`, `stream-link-connect` into a table at `Unit`, `stream-link-accept`, the listener closed, the table closed | `profile (ports): def onward-make names crossing seal-arr outside the port set of profile stream-protocol` |
| R1b | R1's clause plus `seal-arr` | `… def onward-make names crossing buf-new …` |
| R1c | R1's clause plus `seal-arr seal-bytes buf-new buf-put bbuf-new bbuf-put` | runs, exit 12: the connect's link id 1, the accept's id 2, every handle closed |
| P3 | `stream-link-accept`'s `acc-err` arm answering an arm that holds no `LSock` | `load: field binder usage mismatch` |
| P5 | `tether-protocol.chiral` listing `nb-sock-connect-in` (with R1c's six), no def naming it; a root importing it alone | runs, exit 42 |
| P6 | a root importing `stream-protocol` (R1c's clause) with a def naming `nb-sock-connect-in` | `profile (ports): def reach names crossing nb-sock-connect-in outside the port set of profile stream-protocol` |
| P7 | a root importing both `stream-protocol` and `tether-protocol` | `… def stream-listener-close names crossing lsock-close outside the port set of profile tether-protocol` |
| P8 | ⚑ *retired 2026-11-22, SN-47: said `runtime/poll` loaded under `(ports nb-poll sock-close)`, runs, exit 42, the measurement behind `nb-poll` in every column; `sock-link.chiral` imports no `runtime/poll` (`E357` SPEC §16, C2) and no column lists `nb-poll` (§9)* | none |
| P9 | R1c with `base-connection.chiral` importing `protocol/shrednet/hop-table` alone | runs, exit 12 |

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| A. the target's rows, decisions 2 and 3 (`:301-302`) | rows at `E357`'s landed types, written from the landed face; a fixture binding each row to its def | a row's type is elaborated in the empty scope and must be a type (`lib/surface/parse.chiral:883-918`); rows generic in `B`, erased in `c` and at `w` in `n` and `h` elaborate (P1); a def annotated at a row's type over the def's name loads, and a drifted row is refused (P2, P2m, P2m2) | agrees. **Constrains:** the rows are copied verbatim from the landed heads of `hop-table.chiral` at step 0, since `E357` is unbuilt and its SPEC spells the result sums' parameters but not every head; the binding fixture is the guard that keeps them equal (decision 3). ⚑ *2026-11-22, SN-39: the table now types `((l) (p) (B) (r) (v) (k) (g))` and every def over it is generic in `r v k g` (`E357` SPEC §11, SN-27), and `connection-open` takes the client and the destination as `(SkeletonField c (Party k))` and the service as `(Maybe Bytes)` (§8, SN-22); P1 measured the table at three parameters, so each row is generic in the four more erased binders as in `B`, unmeasured, and still copied from the landed head* |
| B. the target file's imports, the design's file table (`:263`) | `protocol/shrednet/hop-table` alone | names are reached through transitive imports (P9); `connection-open` takes a `(Route I64)` (`docs/arcs/parts/shrednet-SN7.md:337`), and `E357` SPEC step 1's import list names no `prelude/route` (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:176-178`) | agrees, with one condition: `base-connection.chiral` adds `(import "prelude/route")` only if the landed `hop-table.chiral` does not reach it. Reported to the session for `E357`'s audit (§5). ⚑ *Since taken: `E357` SPEC step 1 imports `prelude/route` (`:176`), so the condition adds no import (§5)* |
| **C. the clauses, decision 5 (`:304`), `SN13` decisions 3 and 18 (`docs/arcs/parts/shrednet-SN13.md:364`, `:379`)** | each `(ports …)` clause is `SN13`'s column exactly (`:329-337`); parcel and ask-and-give name no crossing, so they collapse into every protocol | `port-gate` judges the body of every global the composite loads (`lib/typing/port-gate.chiral:104-117`, over `sig-globals`), and a prim is named as a crossing when `sig-prim-crosses` holds (`:57`; `lib/typing/kernel.chiral:414-415`), which is `ty-crosses` of its type (`:332-336`): an arrow whose row has any entry or any variable crosses (`lib/typing/effect-row.chiral:76-82`). The region externs `buf-new`, `buf-put` (`(row (st s))`), `bbuf-new`, `bbuf-put` and the seals `seal-arr`, `seal-bytes` (`(row e)`) are such arrows (`lib/memory/buf.chiral:41-42`, `:59-60`, `:67-68`). The codec names all six: `E354`'s header build inside `seal-arr` (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:65`, `:287`, `:293`, `:314`) and `E358`'s `onward-make` (`docs/elements/specs/E358-audience-views-one-reader-parcels-SPEC.md:176`, `:262`). Every protocol file imports `base-connection`, which imports `hop-table`, which imports `parcel` | **refuses.** R1 is refused under the stream column; R1c runs with the six added. No form at `SN13`'s column admits a program that loads the parcel codec, so no protocol admits any program. See Refusals. ⚑ *Settled 2026-11-22 by revisit SN-12 (`records/shrednet.md`), reading 2: the six are no crossings and no column gains them; each clause stays `SN13`'s column (`docs/arcs/parts/shrednet-SN14.md:304`, `docs/arcs/parts/shrednet-SN13.md:364`), and this element builds after `E261`'s charge reads an extern whose row holds only region entries and row variables as no crossing, a change in `E261`'s lane that no row holds yet (`docs/arcs/parts/shrednet-SN14.md` residue 4). The re-run adds it to step 0 and row O* |
| D. the establishment module, decision 8 (`:307`), the module table (`:280-285`) | four defs answering links into the table, generic in `B`, the `LSock` and the table on every arm of the accept; *"if `node-link-stream` gains a refusal arm … these defs hand the `Sock` back on it"* (`:293-294`) | `E357` row H gives `node-link-stream` the refusal `node-link-refused (1 back H) (1 t …)` with `H` the `Sock` (`E357` SPEC `:97`); the crossings answer `LisR`, `ConnR`, `AccR` (`lib/ports/sock.port:31-48`, `:63`, `:73-75`); R1c runs the four defs at `Unit`; P3 refuses an accept that loses the `LSock` | agrees. **Constrains:** each result sum gains a refused arm handing the `Sock` back: `StreamLinkAcceptR ((l CryptoForm) (p CryptoForm) (B (type 0)))` with `stream-link-accepted (id I64) (1 ls LSock) (1 t …)`, `stream-link-accept-err (msg Str) (1 ls LSock) (1 t …)`, `stream-link-accept-refused (1 s Sock) (1 ls LSock) (1 t …)`; `StreamLinkConnectR` with `stream-link-connected (id I64) (1 t …)`, `stream-link-connect-err (msg Str) (1 t …)`, `stream-link-connect-refused (1 s Sock) (1 t …)`. `stream-link-listen` answers `sock-listen`'s `LisR` as it is, and `stream-listener-close` is `lsock-close`. The module crosses, so it carries no `(module …)` form (`E357` row C). ⚑ *2026-11-22, SN-39: `node-link-stream` takes a `(slot Bool)` first (`E357` SPEC §15, SN-33): `stream-link-connect` dials, so it calls at `true`, the slot range 1 to 65534; `stream-link-accept` takes a stranger's link, so it calls at `false`, the local range from 65535, refused only at `I64`'s largest value (`docs/arcs/parts/shrednet-SN18.md:378`, residue 5 at `:1038-1039`). Each sum takes `((l CryptoForm) (p CryptoForm) (B (type 0)) (r CryptoForm) (v CryptoForm) (k CryptoForm) (g CryptoForm))` (SN-27). The module names no `hop-table` constructor or arm, `E357`'s C3 (§11)* ⚑ *2026-11-22, SN-75: the `(slot Bool)` is now a `StreamOrigin` (`E357` SPEC §17): the connect passes `stream-origin-dial` (the slot range, recorded dialed), the accept `stream-origin-accept` (the local range, recorded not dialed); `stream-origin-redial` is `E408`'s relink and this module never passes it (§11)* |
| E. the linear forms in `stream-link.chiral` | none | a linear field binder consumed under a `do` or inside an ω constructor field fails `load: field binder usage mismatch`, measured on this run's close stand-in (the `E357` SPEC's row O); a `case` on `B` is refused, `B` being no data | **constrains:** a `Unit` result is sequenced by `(case … ((unit) …))`; no def here cases `buses`; the defs thread the table through every arm |
| F. the heads, the file table (`:261-268`), decision 4 (`:303`) | protocol files `import` and one `profile`; the target file `import` and one `target`; `.profile`'s structural test (`MAP.md:12`) | R1c, P5 and P9 load files of exactly those heads; a protocol file whose target is imported from another module is admitted (the design's T1, T2) | agrees |
| G. opting in, decision 10 (`:309`; `SN13` decisions 11 and 13, `:372`, `:374`) | a program opts in by importing the file; a second form narrows | P6 refuses a reach outside the imported form; P7 refuses a root importing two protocol files, the intersection (`lib/lowering/compile-front.chiral:413-420`) | agrees: decision 10 as measured |
| H. `nb-sock-connect-in` in the tether column, decision 7 (`:306`) | listed with no module naming it until `SN29` | a clause names declared crossings (`lib/surface/parse.chiral:1011-1026`); `port-gate` reads only what defs name, so an unnamed member admits (P5) | agrees. **Constrains:** `tether-protocol.chiral` imports `ports/sock` for the name. ⚑ *2026-11-22, SN-39 against `SN29` decision 13 (`docs/arcs/parts/shrednet-SN29.md:305`, minted `E403`): `nb-sock-connect-in` leaves every column, `E129` staying the blocking HTTP client (`:306`); the tether column is `SN29`'s connect crossings (start, finish and `csock-close`, over a connecting porttype in `sock.port`, spelled by `E403`'s SPEC), `N3`'s listen, `sock-accept` and `lsock-close`. `E403` builds after this element (`:377-379`) and its catalog row edits both protocol files (`:365`), so `tether-protocol` lists only the crossings its imports' defs name and no establishment crossing at this build; P5's admission is no longer leaned on* |
| I. the round trip, the catalog row's gate | listen, connect, accept, put, step, hear, byte-equal under `stream-protocol` | `write-fd`, `put` and `exit` are in no column (`SN13` `:344-345`), so a root under the form prints nothing; the entry's `I64` is the exit status (`lib/lowering/compile-front.chiral:531-545`, `E270`); `hop-table-step` takes the clock porttype `clock/TI2` lands (`E357` row J), and how a `Clock` is obtained is `records/author-calls.md:754`, unreviewed, carried by `SN13` decision 17 and design decision 6 | **constrains:** the round trip's subject judges in-process and answers one exit code per outcome; the front end compares it. Its clock comes by whatever `:754` rules: under its (a) or (c) the acquisition crossing is in every column (decision 6), under (b) the entry receives it. Step 0 reads which |
| J. the column's other crossings, decision 5 | `E356`'s three and `TI2`'s read present when this builds | `records/author-calls.md:755`, ruled 2026-11-22 (b): *"the table holds the handles and no descriptor integer leaves the TAL floor"*; `sock-fd-number` is in every `SN13` column and in `E357` row I. ⚑ *2026-11-22, SN-47: `E356` lands `sock-poll` over `PollSocks` and `PollLSocks` in its place (SN-43, E356 SPEC `:695`), `E357`'s wake calls it and `sock-link.chiral` imports no `runtime/poll` (SN-44, E357 SPEC §16); every `SN13` column lists `sock-poll` and none `nb-poll` (`docs/arcs/parts/shrednet-SN13.md:331-332`)* | **constrains:** each clause takes its spellings from the `.port` files `E356` and `TI2` land. A column member they do not land is input to the same revisit as row C, and step 0 stops on it; step 0 also confirms `sock-poll` declared and no `sock-fd-number` (§9) |
| K. names, `E342` (`docs/arcs/parts/shrednet-SN41.md:269-270`) | the design's names free (decision 8, `:307`); `base-connection` free (decision 2) | re-grepped at `47d7d13a` with `git grep -w` over `.chiral`, `.prog`, `.port`, `.sh`, `.profile`, `.manifest`: the module, target and profile names, the four defs, and this SPEC's `StreamLinkAcceptR`, `stream-link-accepted`, `stream-link-accept-err`, `stream-link-accept-refused`, `StreamLinkConnectR`, `stream-link-connected`, `stream-link-connect-err`, `stream-link-connect-refused` have no site; no component is a reserved component word and no name a reserved bare word | agrees. The arms take their type's prefix as `E357`'s do (`connection-opened`, `node-link-refused`). Subject prefix `spt-`, judge prefix `gsp-`, both free; the profile and target names are subject names under `SN41` decision 5, so every fixture's own profile and target take `spt-` |
| L. `E341`'s walk and the bounds census | none | a constant naming `insecure` outside `lib/protocol/shrednet/` is a site (`E347` SPEC `:72`); every `bslice` and `str-sub` carries a verdict (`records/bounds-census.md:3-8`) | **constrains:** fixtures name indices through `node-link-crypto-form` and `parcel-crypto-form`; no `bslice` or `str-sub` in the files, subjects or judge. ⚑ *2026-11-22, SN-39: the table's `v` and `k` at `E385`'s `mark-crypto-form` and `party-crypto-form`; `r` and `g` at `E381`'s `hop-crypto-form` and `E401`'s `grant-crypto-form` if step 0 finds both landed, else each root's own `(def spt-… CryptoForm insecure)`, its one `insecure` each, under `tools/test/samples/e379/`, which neither walk reads (`E357` row Q, SPEC `:106`; `E347` SPEC `:72`). Said "no `insecure`" until then* |
| M. the gate's form, design size (`:377-383`) | a shell script on Phase 4's `check` form (`tools/test/profile-target.sh:48-60`) | the shrednet gates are a native judge on `lib/evidence/gate-judge.chiral` built by `judge_build` (`tools/test/judge.sh:1-20`; `E357` SPEC step 5) | **constrains:** a judge `prog/gate-shrednet-protocol.chiral` and a front end `tools/test/shrednet-protocol.sh` on `E357` step 5's pattern; the front end builds and runs, the judge holds every verdict |
| N. the phase number | none | `tools/test/run-tests.sh` runs phases to 165 (`:440-441`); `Phase 1[5-9][0-9]` across `docs/elements/specs/` claims 150 to 172; `Phase 173` occurs nowhere under `docs/`, `records/`, `tools/`, `.planning/`, `lib/`, `prog/` | **constrains:** Phase 173, re-grepped at step 0 |
| O. the build order, design `:384-385` | after `E357` and all it waits on, `clock/TI2` included | `E357` specced, under SPEC audit, unbuilt; its row T orders `E342`, `E341`, `E351`, `E354`, `E358`, `E347`, `E339`, `E349`, `E356`, `clock/TI2` before it (`E357` SPEC `:109`) | **constrains:** this element after `E357`; step 0 checks each. ⚑ *2026-11-22, SN-39: and after `syscall-custody/SC10` (row C's ⚑), `E385` and `E394` before `E357` (`E357` SPEC §8, row T `:109`); `E403` after this element (`docs/arcs/parts/shrednet-SN29.md:377-379`)* |

- **Constraints carried into §3:** rows copied from the landed heads, the
  binding fixture beside them; `prelude/route` in the target file only if the
  landed table does not reach it; the two result sums with their refused
  arms; no `(module …)` in `stream-link.chiral`; `Unit` sequenced by `case`; the connect at `stream-origin-dial`, the accept at `stream-origin-accept` (⚑ *`slot` `true` and `false` until 2026-11-22, SN-75*); `r v k g` on every type naming the table; no `hop-table` token in the six files;
  heads as the file table; `ports/sock` imported by every protocol file; no establishment crossing in `tether-protocol` until `E403`, and no `sock-connect-now` or `sock-peer-cred` in any clause until `E408` (§13);
  the round trip judged in-process by exit code, its clock by `:754`'s ruling;
  clause spellings from the landed `.port` files; `spt-` and `gsp-`; no
  `bslice` or `str-sub`, `insecure` only in row L's two subject constants; a native judge; Phase 173; row O's order.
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
  the same refusal, so the revisit touches `E357`'s SPEC too. ⚑ *Reading 2 taken by SN-12; `syscall-custody/SC10` holds the change and blocks X5 too (`docs/arcs/syscall-custody-arc.md:185`).*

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

- **Change:** at the build's HEAD confirm, each by a named anchor: `syscall-custody/SC10`
  built, a root over the codec under the stream clause loading with none of row C's six listed;
  `E357` built, `lib/protocol/shrednet/hop-table.chiral` holding
  `connection-open`, `connection-put`, `connection-hear`, `connection-close`, `hop-table-link`, `HopTable` at seven parameters with `next-local`,
  `node-link-stream` taking a `StreamOrigin` first with its three arms, `hop-table-dialed` with `hop-table-dialed-read` (⚑ *read `(slot Bool)` until 2026-11-22, SN-75, §11*), with `node-link-refused`, `NodeLinkPlan` and
  `node-link-plan-local`, `sock-link.chiral` holding `hop-table-step`,
  `hop-table-wake` and `hop-table-close`, `pool-bus.chiral` holding its four
  defs, `run_phase 159` in `tools/test/run-tests.sh`; in `lib/ports/` every
  member of each settled clause, each lowered (its `crossing-wraps` row);
  `clock/TI2`'s read named with its porttype; how `:754` ruled; whether `hop-crypto-form` and `grant-crypto-form` have landed (row L); `E403`'s three crossings absent from `sock.port` (row H); `sock-connect-now` absent from `sock.port` and `stream-dial.chiral` absent, `sock-peer-cred` declared or not (§13); `sock-poll` with `PollSocks` and `PollLSocks` declared in `sock.port` and no `sock-fd-number` (row J, §9). Copy each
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
  - `stream-link-accept (=> (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm) (1 ls LSock) (NodeLinkPlan node-link-crypto-form) (1 t (HopTable node-link-crypto-form parcel-crypto-form B r v k g)) (StreamLinkAcceptR node-link-crypto-form parcel-crypto-form B r v k g))`:
    `sock-accept`; on `acc-r` the `Sock` to `node-link-stream` at `stream-origin-accept`, the local range, recorded not dialed (⚑ *`slot` `false` until 2026-11-22, SN-75, §11*), with the plan
    and the table, `node-link-made` answering `stream-link-accepted` and
    `node-link-refused` answering `stream-link-accept-refused` with the `Sock`
    back; on `acc-err` `stream-link-accept-err` with the `LSock` and the table.
  - `stream-link-connect (=> (0 B (type 0)) (0 r CryptoForm) (0 v CryptoForm) (0 k CryptoForm) (0 g CryptoForm) Str (NodeLinkPlan node-link-crypto-form) (1 t (HopTable … B r v k g)) (StreamLinkConnectR … B r v k g))`:
    `sock-connect`, then `node-link-stream` at `stream-origin-dial`, the slot range, recorded dialed (⚑ *`slot` `true` until 2026-11-22, SN-75*), otherwise as the accept; `conn-err` answers
    `stream-link-connect-err` with the table. ⚑ *Said until 2026-11-22: `node-link-stream` with no range and the table at `B` alone (SN-39, §6).*
  - `stream-listener-close (=> (1 ls LSock) Unit)`: `lsock-close`.
  Never a `Sock` closed unasked; each arm threads the table.
- **Check:** R1c's root over the base `lib/` with step 0's landed modules, its
  clause the settled stream clause, runs: the connect's link id 1, the accept's 65535, `hop-table-dialed` of 1 `true` and of 65535 `false` (SN-75, §11), every handle closed, the exit code pinned at implement time (R1c's 12 was read over one counter, §6).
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
  No other head. `tether-protocol` lists no establishment crossing and no file lists `nb-sock-connect-in`; `E403`'s build adds `SN29`'s three crossings (start, finish, `csock-close`), `N3`'s listen, `sock-accept` and `lsock-close`
  to `tether-protocol`, the three and `N3`'s listen to `connection-protocol`, and `tether.chiral` to both files' imports (decision 7 as SN-39 amends it). No clause lists `sock-connect-now` or `sock-peer-cred`; `E408`'s build adds both to `stream-protocol` and `connection-protocol` and `stream-dial.chiral` to both files' imports (`shrednet/SN50` question 15, §13).
- **Check:** a root importing each file alone loads.
- **Size:** S, four files of about 12 lines.

### Step 3: the subjects and fixtures

- **Target:** `tools/test/samples/e379/`, new: `spt-round-trip.chiral`,
  `spt-establish.chiral`, `spt-tether.chiral`, `spt-pool-bus.chiral`,
  `spt-connection.chiral`, `spt-bind.chiral`, and the load fixture
  `x1-reach.chiral` with its accept twin `x1-reach-ok.chiral`; §7's narrowing fixtures beside them.
- **Change:** every def and every fixture's own profile and target `spt-`; no
  `extern`; `insecure` only in each root's two constants for `r` and `g` (row L), `v` and `k` at `mark-crypto-form` and `party-crypto-form`; a table read only through `hop-table-link` and, for E1's record, `hop-table-dialed` (SN-75, §11), built at start by the open constructor with `next-link` 1 and `next-local` 65535 unless a row says otherwise.
  - `spt-round-trip`, importing `stream-protocol` alone (row I): listens on
    the path its front end hands as the one argument it can read without a
    crossing outside the column (a path compiled into the subject by the front
    end's build step, under 108 bytes, `E338`'s guard); connects; accepts;
    `connection-open` on the connect's link with a one-step route, `n` 2048,
    `h` 8, the client and the destination `sf-opaque` and the service `none`, since the subject holds no party (`docs/arcs/parts/shrednet-SN40.md:314-315`); `connection-put` of a payload of a fixed pattern made by
    `payload-make`; `hop-table-step` until `connection-hear` answers or 64
    steps pass; the heard `heard-local-destination`'s payload compared
    byte-equal by `payload-bytes`; the connection closed, the table closed by
    `hop-table-close`, the listener by `stream-listener-close`. Exit 42 on the
    byte-equal hearing, a distinct code per other outcome, pinned at
    implement time.
  - `spt-establish`, under `stream-protocol`: E1 and E2 of §4 as distinct exit
    codes over one run (a connect to a path with no listener; a listen on a
    path already bound; a connect and an accept on one fresh table, each id and its `hop-table-dialed` read (SN-75, §11); a table started at `next-link` 65535 by the open
    constructor, so `stream-link-connect` answers its refused arm with the
    `Sock`, which the subject closes; a table at `next-link` 1 and `next-local` 9223372036854775807, so `stream-link-accept` answers its refused arm with the `Sock` and the `LSock` and a connect on the same table is made at 1).
  - `spt-tether`, `spt-pool-bus`, `spt-connection`: each imports its protocol
    file and calls one def of each module the file imports, exit 42.
  - `spt-bind`: P2's form, one `spt-bind-<row>` def per row, importing
    `base-connection` and `hop-table`, exit 42.
  - `x1-reach`: a root importing `stream-protocol` with a def naming
    `nb-sock-connect-in`, a declared crossing in no column after `SN29` decision 13 (P6); the twin drops that def and exits 42.
- **Size:** M, about 160 lines, and about 100 for §7's fixtures.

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
  report if the full mutant set would pass 300 s; §7's drop-one rows and M14's compiler build are measured with it.
- **Size:** M. Judge about 300 lines, front end about 120, one line; §7 adds about 100 to the judge and 50 to the front end.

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
    `lis-err` (FD-206's `EADDRINUSE`); the connect's id is 1, from the slot range, and the accept's
    65535, from the local range (SN-33, §6); `hop-table-dialed` of 1 answers `true` and of 65535 `false` (SN-75, §11).
  - **E2** from a table at `next-link` 65535, `stream-link-connect` answers
    `stream-link-connect-refused` with the `Sock`; from a table at `next-local` 9223372036854775807, `stream-link-accept` answers `stream-link-accept-refused` with the `Sock` and the `LSock`, and a connect on it is made at 1.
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
  - **C3** import census: each protocol file's imports under `lib/protocol/shrednet/` are exactly `base-connection` and its kind's modules in
    `SN13`'s split (`docs/arcs/parts/shrednet-SN13.md:347-356`), as Step 2 lists them; no clause is restated in the judge (`SN15` decision 3), `E403` adding `tether` to two files' rows (§8), `E408` adding `stream-dial` to `stream-protocol`'s and `connection-protocol`'s (§13). ⚑ *Said until the SPEC audit: each profile's `(ports …)` equals the settled clause, as a set*
  - **S1** `stream-link.chiral` carries no `(module …)` form. **NG1** to **NG8**, **NC1** to **NC3**: `SN15`'s narrowing gate, §7.
- **Named phase:** Phase 173, `tools/test/shrednet-protocol.sh`, judge
  `prog/gate-shrednet-protocol.chiral`, subjects under
  `tools/test/samples/e379/`.
- **Mutants, each run** (the design's at `:386-390`, then this SPEC's; SN-39's M9 and M10 in §6, re-read by SN-75 in §11, `SN15`'s M11 to M14 in §7, SN-75's M15 in §11, M16 in §13 from `E408`'s build):

  | # | edit | breaks | red set |
  |---|---|---|---|
  | M1 | `stream-link-accept`'s `acc-err` arm drops the `LSock` | the listener lost on one failed accept | L1, RT1, E1, E2, F2, F3, X1 (refused at load, P3); §7's rows |
  | M2 | the accepted `Sock` closed and never handed to `node-link-stream`, `stream-link-accepted` answering the table's `next-local` | the peer's parcel has no link to arrive on | RT1 |
  | M3 | a protocol file gains a `def` | a protocol file carrying code | C1 |
  | M4 | a target row at a type its def lacks | the target drifts from `E357`'s face | B1 |
  | M5 | `stream-link-connect` closes the `Sock` on `node-link-stream`'s refusal | a handle closed unasked | E2 |
  | M6 | `stream-protocol` drops `sock-listen` | no stream program can listen | L1, RT1, E1, E2, X1; §7's rows |
  | M7 | `stream-link.chiral` names `nb-sock-connect-in` in a def | a crossing outside the stream column in the stream module | C2, L1, RT1, E1, E2, F2, F3, X1; §7's rows |
  | M8 | `tether-protocol` names a target other than `base-connection` | one target across four sets broken | C1 |

  A red outside a pin is a finding, never a re-pin without a reason written
  beside it.
- **Done when:** `tools/test/run-tests.sh` prints Phase 173 green with every
  mutant at its pinned red set, Phase 159 green beside it, and the ledger row
  reads `built`.

## 5. Residue and links

- **Blocked on:** `syscall-custody/SC10` (`docs/arcs/syscall-custody-arc.md:185`), row C as revisit SN-12 settled it on
  `docs/arcs/parts/shrednet-SN14.md` (decision 5, residue 4), with `SN13`
  decision 3 and `E357`'s X5 under it; reading 2 of §2's three taken. Reading 2
  is `E261`'s lane (`docs/elements/ledger.md:514`). Row J's `:755` question
  goes to the same revisit.
- **For the session, `E357`'s SPEC audit:** X5's accepted fixture loads the
  codec under the stream column and meets row C's refusal; step 1's import
  list names no `prelude/route` though `connection-open` takes a `(Route
  I64)` (row B). ⚑ *Both since taken: `syscall-custody/SC10` holds X5's refusal, and `E357`'s Step 1 imports `prelude/route` (`E357` SPEC `:176`), so row B's condition adds no import.*
- **Deliberately unbuilt:** ⚑ *the protocol mutants, the union and per-form census were listed here until 2026-11-22, now §7's*;
  the tether's establishment module
  and crossings (`E403`, `shrednet/SN29`); the `.profile` move (`canvas/G3`); conformance of a
  composite to its target (`ownership-and-trust/O17`); the protocol a
  connection carries (`shrednet/SN40`); a rule's protocol (`shrednet/SN27`);
  priority classes (`shrednet/SN46`); `N3`'s listener (`native-protocol/N3`);
  `SN43`'s credential read (`shrednet/SN43`); the socket file's removal
  (`sys-face/SF19`, `E149`); the open `hop-table` constructor E2 uses
  (`enforcement/N54`); a dial inside a program's loop: `stream-link-connect` crosses the blocking `sock-connect`, which waits while the listener's queue is full (`LXAFUNIXC:1574`, `:1620-1626`), so it is the one-shot dial before the loop, and a dial in the loop is `E408`'s `stream-dial-step` over `sock-connect-now` (`shrednet/SN50` question 14, §13).
- **Owed research:** `pledge(2)`, `SN13`'s; nothing new pinned here.
- **Follow-on:** ⚑ *`SN15`'s DESIGN audit (PASS) and this SPEC's audit over §6 and §7 are done (§8)*; after `SC10` lands, step 0 reads it, no clause patched since none
  gains row C's six; the status leaves `blocked`; then
  implement after `E357`.
- **Related:** [[arcs/parts/shrednet-SN14]], [[arcs/parts/shrednet-SN13]],
  [[arcs/parts/shrednet-SN7]], [[arcs/shrednet-arc]], [[banks/profile]],
  `E261`, `E338`, `E342`, `E354`, `E357`, `E358`, `clock/TI2`.

## 6. Revisit SN-39, 2026-11-22: two link ranges, the table's seven parameters, `connection-open`'s parts, and the tether's own crossings

Four triggers, each landed after this SPEC was written:

1. `E357`'s SN-33 (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md`
   §15, `:1443-1542`; `docs/arcs/parts/shrednet-SN18.md:378`, residue 5 at
   `:1038-1039`): `HopTable` counts the slot range in `next-link` and the local
   range in `next-local` from 65535, and `node-link-stream` takes a
   `(slot Bool)` first. `E397`'s R1 rests on the accept at `false`
   (`docs/elements/specs/E397-forwarding-heard-hop-sent-on-SPEC.md:324`).
2. `E357`'s SN-27 (§11, `:1023-1154`): `HopTable` takes `l p B r v k g`, every
   def over it generic in the four after `B`; `hop-table-link` is the one
   reader of a link outside the three modules; C3 keeps the `hop-table`
   constructor in `E357`'s modules within `lib/protocol/shrednet/`. Its residue
   3 names this SPEC's `:71`.
3. `SN40`'s residue 6 (`docs/arcs/parts/shrednet-SN40.md:430-432`), landed by
   `E357` §8: `connection-open` takes the client and the destination as
   `(SkeletonField c (Party k))` and the service as `(Maybe Bytes)`; this
   SPEC's subject passes `sf-opaque`, `sf-opaque` and `none` (`:314-315`).
4. `SN29` decision 13 (`docs/arcs/parts/shrednet-SN29.md:305`), minted `E403`
   (`docs/elements/catalog.md:834`): `nb-sock-connect-in` leaves
   `tether-protocol` and `connection-protocol`; `SN29`'s start and finish,
   over a connecting porttype in `sock.port`, `N3`'s listen, `sock-accept` and
   `lsock-close` join, deferred to this revisit with fixtures P5, P6 and the
   drop-one pin.

**Verdict: AMEND.** Shape A, the six files, the four defs and their names, the
two result sums' arms, row C's block on `syscall-custody/SC10`, and every other
row and mutant hold.

**What moved, in place with 370 lines held through `:370`:** the blocked note
`:16-23` (now naming `SC10` and SN-12's reading); §1 `:45`; rows A `:86`, D
`:89`, H `:93`, L `:97`, O `:100`; the constraints `:105-109`; the refusals'
end `:134`; Step 0 `:153-157`, `:162`; Step 1 `:187-194`, `:198`; Step 2
`:214-215`; Step 3 `:225-226`, `:232`, `:243`, `:249`; §4 E1 `:304-305`,
E2 `:307`, C3 `:320`, M2 `:330`, M7 `:335`; §5 `:346-348`, `:354`, `:357`,
`:365-366`.

**The ranges.** `stream-link-connect` dials a link another node may name as an
onward step, so it calls `node-link-stream` at `slot` `true`: refused with the
`Sock` outside 1 to 65534. `stream-link-accept` takes whatever connected, so it
calls at `false`: the local range, refused only at `I64`'s largest value. A
peer cycling connects on a stream listener spends no slot id. In one table the
connect's link is 1 and the accept's 65535, where R1c read 1 and 2 over one
counter, so Step 1's check pins its exit code at implement time. E1 reads both
ids; E2 adds a table at `next-local` 9223372036854775807 whose accept is
refused with the `Sock` and the `LSock` while a connect is made at 1.

**The parameters.** Every type naming the table carries `r v k g` after `B`,
the two defs and the two sums generic in them, instantiating none. The target's
rows are still copied from the landed heads, which now carry the four and
`connection-open`'s three arguments. `stream-link.chiral` threads the table and
cases it nowhere, so `E357`'s C3, which walks every `.chiral` under
`lib/protocol/shrednet/`, finds no `hop-table` token in the six files and
Phase 159 stays green beside Phase 173. Subjects under
`tools/test/samples/e379/` sit outside that walk: they build a table by the open
constructor, as E2 already did (`enforcement/N54`), and read a link only
through `hop-table-link`. Their `r` and `g` follow `E357` row Q.

**The tether column.** `E403` builds after this element and after `N3`
(`docs/arcs/parts/shrednet-SN29.md:377-379`), and its catalog row edits both
protocol files (`:365`, *"two protocol files about 6"* at `:374`). At this
build start, finish and `N3`'s listen are undeclared, and a clause names only
declared crossings (row H). `sock-accept` and `lsock-close` are declared, but
no module `tether-protocol` imports names them. Taken: `tether-protocol` lists
`SN13`'s two shared rows (`docs/arcs/parts/shrednet-SN13.md:331-332`) and no
establishment crossing; no clause lists `nb-sock-connect-in`; `E403`'s build
adds start, finish, `N3`'s listen, `sock-accept` and `lsock-close` to
`tether-protocol`, start, finish and `N3`'s listen to `connection-protocol`,
and `tether.chiral` to both files' imports. Weighed and refused: listing
`sock-accept` and `lsock-close` now pins two drop-one rows as admitted until
`E403`, where decision 12's one pin for `nb-sock-connect-in` was, and admits
nothing a tether program could use, since its establishment module is
`E403`'s. Under the taken reading every listed crossing is named by a def the
form imports (`SN13` decision 12, `:373`), so the drop-one census has no
exception. P5's admission of an unnamed member is no longer leaned on. P6
stands for X1: `nb-sock-connect-in` is still declared and is now in no clause.
P7 also stands at this build, since `tether-protocol` lists no `lsock-close`;
after `E403`, a root importing both files is refused at `sock-listen` or
`sock-connect` instead.

**Mutants SN-39 adds** to §4:

| # | edit | breaks | red set |
|---|---|---|---|
| M9 | `stream-link-accept` calls `node-link-stream` at `stream-origin-dial` (⚑ *at `slot` `true` until 2026-11-22, SN-75, §11*) | an accepted link spends the slot range and is recorded dialed; a stranger cycling the listener ends the dialled links and enters `peers-heard` | E1, E2 |
| M10 | `stream-link-connect` calls at `stream-origin-accept` (⚑ *at `slot` `false` until 2026-11-22, SN-75*) | a dialled link no other node's route can name, recorded not dialed | E1, E2 |

Each is a mutant of `stream-link.chiral`. Its needle is fixed at implement time
and checked once by the front end (§3 step 4). Every other row stays green
under each: RT1 opens on whatever id the connect answers.

**Probes owed, none run** (text-level revisit; builds are on hold): R1c's
root at Step 1's check, with the slot arguments and the table at seven
parameters, reading ids 1 and 65535; E2's two tables. Any other reading stops
the run.

**Size.** Step 1 grows by about 4 lines (the slot arguments and the four
binders on each signature), Step 3 by about 10 (E2's second table, the two
constants per root), and the judge by about 10.

**Prior art.** SN-32's pins carry the range split: Tor splits a channel's
circuit ids by who opened it (`TORCREATE:77`), and QUIC issues connection ids
in one rising sequence (`RFC9000:1345`), both under FD-53
(`records/findings.md:1403`). FD-65 (`:2114`) carries the narrowing set.
Neither the range nor the tether column opens a new fork: the first is SN-32's
rule applied at its two call sites, and the second is the order `SN29` fixed.
`pledge(2)` stays `SN13`'s owed research.

**Residue.**

1. `SN13`'s sets table (`docs/arcs/parts/shrednet-SN13.md:334`) still puts
   `nb-sock-connect-in` in the tether and connection columns. `SN29` decision
   13 moves it, and the table's re-spelling is for `SN13`'s revisit or the
   session. ⚑ *Taken by SN-40: `SN13` `:334`, `:344`, `:354` re-spelled.*
2. `SN14` decision 12 folds `SN15`'s narrowing gate into this element, and the
   catalog row carries it, but §1's non-goals (`:44-45`), §4 and §5 (`:355-356`) still
   leave it to `SN15`. That needs a revisit with `SN15`'s fold as its
   trigger; this run does not take it. ⚑ *Taken by SN-40, §7.*
3. `SN40`'s residue 2 (`docs/arcs/parts/shrednet-SN40.md:420-421`): `SN14`
   decision 9's pathname deferral is answered by `SN40` decision 8 (the
   pathname stays). This run does not take it.
4. `E403`'s SPEC (a scaffold) carries the edit to `tether-protocol` and
   `connection-protocol` and re-pins this element's C3, F1, F3 and the
   drop-one census for those two forms at its build.
5. `E397`'s R1 now has the accept at `false` written here.
6. The catalog row (`docs/elements/catalog.md:810`) is re-spelled for the
   tether clause and the drop-one census. The ledger row (`docs/elements/ledger.md:632`)
   names neither and stands.
7. A `pipeline-audit` SPEC re-audit of this amendment. The status stays
   `blocked` on `SC10`. ⚑ *Done, §8.*

## 7. Revisit SN-40, 2026-11-22: `SN15`'s narrowing gate in §4

The trigger is `docs/arcs/parts/shrednet-SN15.md`: decision 1 folds the row
into this element's gate, and §5 (`:197-265`) and §6 (`:288-305`) give the
rows, the censuses and the mutants. `SN14` decision 12
(`docs/arcs/parts/shrednet-SN14.md:311`) and the catalog row
(`docs/elements/catalog.md:810`) already carry the fold (SN-12, SN-39); §1,
§4 and §5 still left it to `SN15` (§6 residue 2).

**`SN15`'s audit state.** `SN15`'s design has had no DESIGN audit. Its front
matter reads `status: draft` (`shrednet-SN15.md:8`), its roster row reads
`designed` with element `unminted` (`docs/arcs/shrednet-arc.md:183`),
`records/shrednet.md` holds no audit row for it (SN-12 read it as a trigger
only), and the file's one commit is its design run (`a3bba4bd`). This SPEC
therefore carries an unaudited design's gate. A `pipeline-audit` DESIGN run on
`SN15` is owed before this SPEC's audit, and the rows below move with what it
finds. `SN15` also predates SN-39: its decision 6 pins the drop-one rows for
`nb-sock-connect-in` in `tether-protocol` and `connection-protocol` as admitted
until `SN29` (`:227-230`, `:261`), and its NG1 and NG4 twins call
`nb-sock-connect-in` under `connection-protocol` (`:217-218`). After SN-39 no
clause lists it and no drop-one row is pinned (`SN14` decision 12, `:311`;
§6). The rows below follow SN-39, and the design's text is the audit's to
bring level. ⚑ *Since run: `SN15` §7, PASS, its text levelled with SN-39; this SPEC's audit is §8.*

**Verdict: AMEND.** Shape A, the six files, row C's block on
`syscall-custody/SC10` and every row and mutant of §4 and §6 hold. The gate
gains `SN15`'s rows, censuses and mutants, the mutants renumbered M11 to M14
past §4's M1 to M8 and §6's M9 and M10.

**What moved, in place with 502 lines held through `:502`:** the blocked note
`:22-23`; §1 `:43-45`, `:50`; Step 3 `:224`, `:250`; Step 4 `:277-278`; §4 S1
`:321`, the mutants' lead `:325`; §5 `:355-356`, `:365`; §6 residue 1 `:486`
and 2 `:490`.

**The rows.** Each in Phase 4's `check` form
(`tools/test/profile-target.sh:47-60`): an exit and a substring, judged by
Step 4's judge. A refusal greps `E261`'s Reason with the def's name where the
fixture fixes the def, and the profile's name alone where the offending def is
a kind module's, since `E261` names the first def in stored order
(`lib/typing/port-gate.chiral:17-25`; `SN15` decision 10). Fixtures sit under
`tools/test/samples/e379/`, every def and every fixture's own form `spt-`
(row K). A twin differs from its fixture in the form alone (`SN15` decision 5).

| # | fixture | want | twin, `check` exit 0 |
|---|---|---|---|
| NG1 | X1's fixture: under `stream-protocol`, a def naming `nb-sock-connect-in` (P6) | 1, X1's text | X1's twin (the def dropped) and a second with X1's body and no form, importing `ports/sock` alone |
| NG2 | under `tether-protocol`, `compile-main` calls `sock-connect` | 1, `def compile-main names crossing sock-connect outside the port set of profile tether-protocol` | the same body under `connection-protocol` |
| NG3 | under `stream-protocol`, `compile-main` calls `pool-create` | 1, the same text at `pool-create`, `stream-protocol` | under `connection-protocol` |
| NG4 | under `pool-bus-protocol`, `compile-main` calls `nb-sock-connect-in` | 1, at `nb-sock-connect-in`, `pool-bus-protocol` | no form, `ports/sock` alone. ⚑ *`SN15` `:217-218` put it under `connection-protocol`, which lists no `nb-sock-connect-in` after SN-39* |
| NG5 | under `connection-protocol`, `compile-main` calls `socketpair` (`SN13` decision 6) | 1, at `socketpair`, `connection-protocol` | no form, `ports/sock` alone |
| NG6 | `stream-protocol` beside an import of `pool-bus.chiral` | 1, `outside the port set of profile stream-protocol` | F3 |
| NG7 | `tether-protocol` beside an import of `stream-link.chiral` | 1, `outside the port set of profile tether-protocol` | F3 |
| NG8 | a stream root applying `node-link-bus` to its table at `Unit` | 1, `load:` | the maker applied to a table at `(BusHandlesVec node-link-crypto-form)` with `pool-create`'s `PoolR` (`E357` SPEC `:194`) under `pool-bus-protocol` (`SN15` §5, its audit's item 1) |

`SN15`'s NW1, a program under `connection-protocol` calling one def of each
kind module, is F3 as Step 3 writes `spt-connection`, so it adds no fixture;
NG6's and NG7's twins are F3. `SN15`'s load census is L1, not repeated.

**The censuses.**

- **NC1 drop-one.** For each of the four protocol files and each crossing `c`
  its `(ports …)` clause lists, read from the file by `read-all-str` and never
  restated in the judge (`SN15` decision 3), a root importing the file and
  declaring its own `spt-` form at the list less `c`, `(target
  base-connection)`, is refused by `E261` naming `c` and that form (`SN15`
  probe D1). No row is pinned: every listed crossing is named by a def the
  form imports (`SN13` decision 12, `:373`; §6). At `SN13`'s columns as SN-39
  and SN-47 leave them that is 56 rows (stream 9, tether 5, pool bus 21,
  connection 21), one more per column if `records/author-calls.md:754` rules an
  acquisition crossing; `sock-poll` stands where `sock-fd-number` stood and no column lists `nb-poll` (§9). ⚑ *Said 60 rows (stream 10, tether 6, pool bus 22, connection 22) until 2026-11-22*.
  `E403`'s, `E408`'s (two each in stream and connection, §13), `N3`'s, `SN43`'s and `TI2`'s crossings add rows by editing the
  files alone (`SN15` decision 7).
- **NC2 union.** The set of the three kind files' lists equals
  `connection-protocol`'s; a red names each side's surplus.
- **NC3 no kind module declares a form.** No `(profile` head in
  `hop-table.chiral`, `sock-link.chiral`, `stream-link.chiral` or
  `pool-bus.chiral` (`SN13` decision 11, `:372`), and in `tether.chiral` once
  `E403` lands it and `stream-dial.chiral` once `E408` does (§13).

**Mutants SN-40 adds** to §4, `SN15`'s M1 to M4 in order:

| # | edit | breaks | red set |
|---|---|---|---|
| M11 | a `lib` copy whose `stream-protocol.chiral` lists `pool-create` too, importing `ports/pool` if its imports do not already declare it | a form granting a crossing its modules never name (`SN15` §The position, CWE 250's neighbourhood) | NG3, NC1's row for `pool-create` under `stream-protocol`; C3 green, `ports/` lying outside its walk, and NC2 green, `pool-create` being in `connection-protocol`'s list |
| M12 | a `lib` copy whose `pool-bus-protocol.chiral` drops `fd-dup` | a kind module naming a crossing its form omits | L1, F2, NG4, NG8's twin, NC2, and each NC1 row of `pool-bus-protocol` whose refusal `E261`'s stored order turns to `fd-dup` |
| M13 | a `lib` copy whose `connection-protocol.chiral` drops its `pool-bus` import | the base form no longer reaching every kind | NC1's twelve `connection-protocol` rows for `SN13`'s pool and descriptor crossings (`docs/arcs/parts/shrednet-SN13.md:335-337`), F3 and so NG6's and NG7's twins, C3 |
| M14 | Phase 4's `port-gate-off` edit (`tools/test/profile-target.sh:344-346`), one compiler built by `mutant_build` (`tools/test/mutant.sh:130`) | `E261` judging nothing | NG1 (with X1) to NG7, every NC1 row; NG8, every twin and every other row green |

M11 to M13 run as `crypto.sh` runs its library copy
(`tools/test/crypto.sh:225-228`), through Step 4's `JB_LIB`, with no compiler
build. M14 is the one compiler mutant: built in scratch from the tree with
the edit, never promoted, so §3's note on leaves holds. Each pins its whole red
set, Phase 4's rule.

**§4's mutants beside the new rows** (derived, unmeasured). M1 refuses
`stream-link.chiral` at load (P3), so it adds every row whose root loads it:
NG1, NG3, NG4, NG5, NG6, NG7, NG2's and NG3's twins, NG8's twin, and NC1's
stream, pool bus and connection rows; NG8 stays green, its `load:` matching
P3's text. M6 adds NG1, NG3 and the NC1 stream rows whose refusal turns to
`sock-listen`; NG6 and NG8 stay green. M7 adds NG1, NG3, NG4, NG5, NG8's twin, NG2's and
NG3's twins, and NC1's stream, pool bus and connection rows; NG6, NG7 and
NG8 stay green, each grepping a profile's name or `load:`. M2 to M5 and M8 to
M10 add none, M8 on the condition C1's pin already makes, that the other
target loads. Where `E261`'s stored order decides which crossing a refusal
names (`port-gate.chiral:22-25`), Step 4's first full run measures it and the
pin is written with that reason beside it (§4's rule at `:338-339`).
Deriving these showed M1's, M6's and M7's own pins (`:329`, `:334`, `:335`)
leaving out rows that load the mutated file: E2 and X1 under all three, L1
under M6 and M7, and E1, F2 and F3 under M7. ⚑ *Taken by the SPEC audit, §8, into `:329`, `:334`, `:335`;* this trigger does not
reach those pins.

**Open for `SN15`'s DESIGN audit.** ⚑ *All three settled by it (`SN15` §7) and carried by §8.*

1. NG8's twin: `node-link-bus` takes `pool-create`'s `(PoolR 79332)`
   (`E357` SPEC `:194`), and `pool-create` is in no stream clause, so the twin
   `SN15` `:219-220` describes cannot be a stream root under
   `stream-protocol`; its form, `pool-bus-protocol` or none, is the audit's.
2. C3 states each clause in the judge, where `SN15` decision 3 reads the lists
   from the files and calls a second copy a third statement. L1 and NC1
   together fix each list to what its imports' defs name, so C3 catches only
   an import drift that keeps the two equal, which NG3 and NG6 also catch for
   the stream file. Whether C3 stays, narrows or goes is the audit's.
3. `SN15` decision 6 and its NG1 and NG4 twins against SN-39, above.

**Plan.** Step 3 gains NG2 to NG8 and the twins of NG1 to NG5 and NG8, about
13 files at about 8 lines. Step 4's judge gains the NG rows, NC1's loop over
each clause, NC2 and NC3; its front end gains M11 to M13's edits and M14's
`mutant_build`. NC1 costs about 56 `check` runs at about 0.5 s each by
`SN15`'s timings (`shrednet-SN15.md:90-91`, unpinned), about 28 s on the base
run; M14 re-runs every NC1 row, M11 to M13 their forms' rows, and M14's
compiler build is unmeasured. Step 4's 300 s stop covers all of it.

**Probes owed, none run** (text-level revisit). `SN15`'s D1, D2, X0, X1 and
R1 ran on a stand-in overlay (`shrednet-SN15.md:69-91`) and none on these
files; Step 4's first full run is the first measurement.

**Prior art.** `SN15`'s stand: FD-65 (`records/findings.md:2114`) for the
direction `E261` checks, a smaller set refused where a larger is required.
The surplus direction, a declared permission no code uses, is Android's
over-privilege analysis (Felt and others, *Android Permissions Demystified*,
CCS 2011, the Stowaway tool), still unpinned and owed; a query of
`records/findings.md` for `stowaway`, `over-privilege` and `overprivilege`
matches nothing. `pledge(2)` stays `SN13`'s owed research. No new fork: the
fold is `SN15` decision 1, which `SN14` decision 12 took.

**Residue.**

1. `SN15`'s DESIGN audit, before this SPEC's audit, carrying items 1 to 3. ⚑ *Done, PASS (`SN15` §7).*
2. `SN15`'s roster row (`docs/arcs/shrednet-arc.md:183`): after that audit,
   element `E379` and state following `E379`'s (`SN15` residue 3), clerical.
3. The SPEC audit then covers §6 and §7 together, with the three pins named
   above. The status stays `blocked` on `SC10`. ⚑ *Done, §8.*

## 8. SPEC audit, 2026-11-22

**PASS** at text level, no author-tier FLAG. The status stays `blocked` on
`syscall-custody/SC10` (row C), so `--mark audited` was not run: it would
overwrite the block. The text holds as audited; after `SC10` lands, step 0
reads it and the status moves to `audited` with no further audit owed for
the text through SN-40. Audited against `SN14` (§5, its §7 SN-39), `SN13`'s
sets and split (`:329-356`) and decisions 3, 6, 11 to 13 and 18, `SN15` §5
and its §7 audit, `E357`'s SPEC (row T `:109`, step 1 `:176-198`,
`hop-table-link` `:198`, `next-local` `:1468`, C3 `:1094-1097`) and `E261`
(`lib/typing/port-gate.chiral:17-25`, `:57`, `:104-117`;
`lib/typing/kernel.chiral:332-336`, `:414-415`;
`lib/typing/effect-row.chiral:76-82`; `lib/memory/buf.chiral:41-42`,
`:59-60`, `:67-68`). No probe run, no compiler run.

**Fixes, each inside its own line so every citation into this file still
lands (lines 1 to 655 held).**

1. C3 (`:319-320`) narrowed to an import census, `SN15` decision 3 as its
   audit settled it: each protocol file's imports under
   `lib/protocol/shrednet/` are `base-connection` and its kind's modules in
   `SN13`'s split, no clause restated in the judge. L1, NC1 and NC2 already
   fix each list to its imports' defs and to the union; a judge-side copy
   would make every joiner, `E403` first, edit the judge. Pins moved with it:
   C3 leaves M6 (`:334`), M11 and M12 (`:587-588`), none of which edits an
   import under `lib/protocol/shrednet/`; C3 joins M13 (`:589`), which drops
   `connection-protocol`'s `pool-bus` import, so the census has a mutant.
   `E403` adds `tether` to the import rows of `tether-protocol` and
   `connection-protocol` with the files it already edits.
2. NG8's twin (`:556`) sits under `pool-bus-protocol` at `(BusHandlesVec
   node-link-crypto-form)`: a `PoolR` comes only from `pool-create` (`SN13`
   decision 9), which no stream clause lists. NG1's and NG4's twins already
   declare no form and import `ports/sock` alone (`:549`, `:552`). M12 gains
   NG8's twin (`SN15` M2 as audited); M7's derived list gains it too, since
   the twin loads `stream-link.chiral` through `pool-bus.chiral` (`:603`).
3. M1, M6 and M7 (`:329`, `:334`, `:335`) now pin every §4 row whose root
   loads the mutated file: E2 and X1 under all three (`spt-establish` and both
   X1 roots import `stream-protocol`), L1 under M6 and M7, and E1, F2 and F3
   under M7 (`pool-bus` imports `stream-link`). B1 and F1 load no
   `stream-link.chiral` and stay green. Each also points to §7's derived rows.
4. Row H (`:93`), Step 0 (`:162`), Step 2 (`:214-215`): `SN29` decision 13
   now names three connect crossings, start, finish and `csock-close`
   (`docs/arcs/parts/shrednet-SN29.md:305`, `E403`'s catalog row
   `docs/elements/catalog.md:834`); the SPEC said two.
5. Row G (`:92`): decision 11 is `:310` and names no opting in; the row rests
   on `SN14` decision 10 (`:309`) and `SN13` decisions 11 and 13 (`:372`,
   `:374`).
6. Row O (`:100`): `E357` row T (`:109`) also orders `E385` before it.
7. Row B (`:87`): `E357` step 1 now imports `prelude/route` (`:176`), so the
   condition adds no import; §5 already said so.
8. Clerical: the blocked note (`:22-23`), §5's follow-on (`:365`), §6
   residue 7, §7's audit-state paragraph, its derived paragraph (`:612`), its
   open items (`:615`) and residue 1 and 3 marked done.

**Held on reading.** Every other `file:line` in §2 to §7 opened and holds,
among them `SN14` `:179-200`, `:243-249`, `:251-311`, `:377-390`; `SN13`
`:353`, `:364`, `:367`, `:372-374`, `:379`; `E357` SPEC `:97`, `:106`,
`:194`, `:404-406`; `lib/lowering/compile-front.chiral:413-420`, `:531-545`;
`tools/test/profile-target.sh:47-60`, `:344-346`; `tools/test/mutant.sh:130`;
`tools/test/crypto.sh:225-228`; `records/author-calls.md:745`, `:754`,
`:755`; `docs/arcs/syscall-custody-arc.md:185`; `docs/arcs/shrednet-arc.md:183`;
`docs/elements/catalog.md:810`; `docs/elements/ledger.md:514`, `:632`;
`docs/arcs/parts/shrednet-SN18.md:378`; `docs/arcs/parts/shrednet-SN40.md:314`.
NC1's 60 rows agree with `SN13`'s columns (stream 10, tether 6, pool bus 22,
connection 22). Phase 173 is claimed by no other SPEC (`E397` `:133` and
`E403` `:627` cite this element's), and `run-tests.sh` still runs to 165.
Six files, the C3 token rule of `E357` and the subjects outside its walk
agree: no file of the six holds the `hop-table` constructor or arm.

**Charter.** Citation truth: fixes 4 to 7. Code-forces honesty: rows A to O
each name what was opened or measured; P1 to P9 and R1 to R1c stay
measured, unpinned, on the `E357` overlay. Plan sizing: steps 0 to 5 each one
commit; steps 1, 2 and 4 carry the build rule as leaves, M14 built in scratch
and never promoted. Gate soundness: every mutant edits a named file and pins a
red set a run reads; fixes 1 to 3. Residue: every `E#` named is minted
(`E403` at `catalog.md:834`), every roster row named exists.

**Measurements owed** (text level; builds on hold): step 0's anchors, `SC10`
first; R1c at step 1 with the slot arguments and the table at seven
parameters, reading ids 1 and 65535, its exit code pinned then; E2's two
tables; NC1's 60 rows, `SN15`'s D1, D2, X0, X1 and R1 so far on a stand-in
overlay only; every mutant's red set, §7's derived rows and the stored-order
rows among them, at Step 4's first full run; M14's compiler build and the
whole run's wall clock against Step 4's 300 s stop.

**Prior art.** No new fork. FD-65 (`records/findings.md:2114`) for the
narrowing direction; Felt and others' over-privilege analysis (CCS 2011)
stays unpinned and owed, with `pledge(2)` (`SN13`'s).

**Residue for the session.** `SN14` decision 7 (`:306`) and its §7 still
name `SN29`'s start and finish without `csock-close`; a clerical re-spelling
for `SN14`'s revisit. `SN15`'s roster row closes into `E379` (`SN15` §7).


## 9. Revisit SN-47, 2026-11-22: `sock-poll` in the clauses, `nb-poll` in none

⚑ Row J (`:95`) left `sock-fd-number` to `records/author-calls.md:755`, and R1
(`:74`), P8 (`:81`) and NC1 (`:571-573`) read `SN13`'s columns with
`nb-poll` in every set. `:755` ruled (b) on 2026-11-22; `E356`'s revisit
SN-43 removes `sock-fd-number` for `sock-poll (=> (1 v PollSocks) (1 w
PollLSocks) I64 SockPollR)` (E356 SPEC `:695`, §6), and `E357`'s SN-44 has the
wake call `sock-poll` once, `sock-link.chiral` importing no `runtime/poll`
(E357 SPEC §16, C2). `SN13`'s columns now list `sock-poll` and no `nb-poll`
(`docs/arcs/parts/shrednet-SN13.md:331-332`, §7). The six files, Step 1's
module, every other row and mutant, and the block on `syscall-custody/SC10`
hold.

**What moved, in place with line counts held:** R1 `:74`, its clause without
`nb-poll` (its pinned refusal on `seal-arr` unchanged, `nb-poll` named by no
def it loads); P8 `:81`, retired, its row kept; row J `:95`; NC1 `:571-573`,
56 rows (stream 9, tether 5, pool bus 21, connection 21).

- Each clause lists `sock-poll` where `SN13`'s column listed
  `sock-fd-number`. Step 2's imports stand: `ports/sock` declares
  `sock-poll`, `PollSocks` and `PollLSocks` when `E356` lands.
- `stream-protocol`'s `lsock-close` stays by the establishment row. Under
  SN-44 `hop-table-step` answers its caller's `PollLSocks` back, and a stream
  program ends it by `lsock-close`; C2's census of `stream-link.chiral` stays
  its four crossings, and P7 stands.
- Step 0 confirms `sock-poll` declared and no `sock-fd-number` left, beside
  `SC10`.
- §8's audit record (`:720`, `:737`) states NC1 at 60 rows, the count at the
  audit; NC1 reads 56 from this revisit.

**Prior art.** SN-43's nix `PollFd` from a `BorrowedFd` (NIXPOLL:18-21,
:38-48, FD-192 at `records/findings.md:5829`). No new fork.

**Residue.** The status stays `blocked` on `SC10`. A `pipeline-audit` SPEC
re-audit reads R1, P8, row J, NC1 and this section. The catalog row
(`docs/elements/catalog.md:810`) and the ledger row
(`docs/elements/ledger.md:632`) name neither `sock-fd-number` nor `nb-poll`,
unchanged.

## 10. SPEC re-audit, 2026-11-22: SN-47's amendment

`pipeline-audit` at SPEC level, text only, over what §9 moved: R1 (`:74`), P8
(`:81`), row J (`:95`), NC1 (`:571-573`) and §9, against `E356` SPEC §6
(`:695`), `E357` SPEC §16 (`:1602-1604`, `:1631-1632`), both re-audited at
`7f03debc`, and `SN13`'s sets (`docs/arcs/parts/shrednet-SN13.md:331-337`,
`:344-345`) with `SN14` §8. **PASS, 4 fixes.** The status stays `blocked` on
`syscall-custody/SC10`. Line counts held, so every `:line` above stands.

**Checked and holding.** `SN13`'s first row lists `sock-poll` where it listed
`sock-fd-number` (`:331`), its second row no `nb-poll` (`:332`), and `:344-345`
puts `nb-poll` in no set. NC1's 56 rows recount from those rows: stream 4 + 1
+ 4 = 9, tether 4 + 1 = 5 with `SN29`'s row empty at this build (row H), pool
bus 9 + 12 = 21, connection 21. `E357` §16 gives `sock-link.chiral` the four
link crossings with `sock-poll` and the monotonic read, no `LSock` crossing
and no `runtime/poll`, so P8 has nothing to measure and NC1's "named by a def
the form imports" holds for `sock-poll` in every column. `lsock-close` stays in
the stream establishment row (`:333`, SN-44), and P7's refusal naming it under
`tether-protocol` stands. R1's stand-in names `sock-close` alone and no
shrednet module exists in `lib/` today, so dropping `nb-poll` from the clause
leaves the pinned `seal-arr` refusal. FD-192 (`records/findings.md:5829`)
carries nix's `poll` over `&mut [PollFd]`. The catalog and ledger rows name
neither crossing.

**Fixes.**
1. R1 (`:74`): the clause omits `sock-send-some`, `sock-recv-some`,
   `sock-poll` and the monotonic read, which "as declared today" left unsaid;
   the note now says `E356`'s three are undeclared until it lands and the
   monotonic read is not listed.
2. Step 0 (`:162`): row J and §9 say step 0 confirms `sock-poll` declared and
   no `sock-fd-number`, and step 0's text did not; it now names `sock-poll`,
   `PollSocks` and `PollLSocks` in `sock.port` and no `sock-fd-number`.
3. NC1 (`:573`): the dated note ran into the next sentence; a full stop.
4. §7's plan (`:631-632`): NC1's cost read about 60 runs and 30 s; now 56 and
   28 s.

**Prior art.** SN-43's nix `PollFd` from a `BorrowedFd`, FD-192, as §9 cites.
No new fork, no author call.

## 11. Revisit SN-75, 2026-11-22: the stream maker takes a `StreamOrigin` (`E357` SPEC §17)

⚑ Row D (`:89`), the constraints (`:105`), Step 0 (`:157`) and Step 1
(`:188`, `:193`) had `stream-link-connect` call `node-link-stream` at `slot`
`true` and `stream-link-accept` at `slot` `false`, and §6's M9 and M10
(`:457-458`) mutated those two `Bool`s. `E357`'s SN-75 (its §17, commit
`6c708f59`; `records/shrednet.md` SN-75) replaces the stream maker's `(slot
Bool)` with `StreamOrigin`: `stream-origin-dial` (slot range, `dialed`
`true`), `stream-origin-redial` (local range, `true`), `stream-origin-accept`
(local range, `false`), and adds `hop-table-dialed`, answering
`hop-table-dialed-read (dialed Bool) (1 t …)`, `true` only for a live
`nl-stream` recording `true` (`E357` SPEC `:186`, `:193`, `:198`). The tether
maker keeps its `Bool`, and no def here calls it. Its table of callers names
this SPEC's two calls (§17, `stream-link-connect` at dial, `stream-link-accept`
at accept) and its M9 (item 3). Verdict **AMEND**: Shape A, the six files,
the four defs, their sums and arms, the ids each call takes, row C's block on
`syscall-custody/SC10`, and every other row and mutant hold. The status stays
`blocked`.

**Each call's origin, by what the code holds.** `stream-link-connect` holds a
`Sock` from `sock-connect`, a stream this program dialed: `stream-origin-dial`,
id from `next-link`, recorded dialed. `stream-link-accept` holds a `Sock` from
`sock-accept`, a stream a stranger opened: `stream-origin-accept`, id from
`next-local`, recorded not dialed. Neither relinks, so neither passes
`stream-origin-redial`; a dialed stream that drops is relinked by `E408`'s
`stream-dial-step`, not by this module. Every id §3 and §4 pin is the one they
pinned: dial is `slot` `true`'s range and accept is `slot` `false`'s.

**What moved, in place with line counts held:** row D `:89`; the
constraints `:105`; Step 0 `:157`, now confirming `StreamOrigin`'s three arms
and `hop-table-dialed`; Step 1 `:188`, `:193`, and its check `:198`, reading
the record of both links; Step 3 `:226`, a subject may read
`hop-table-dialed`, and `:241`, `spt-establish` making one connect and one
accept on a fresh table and reading each record; §4 E1 `:305`; the mutant
list's header `:325`; M9 and M10 `:457-458`.

**The record in the gate.** Before this revisit nothing in §4 read whether a
link was dialed, so an accept passing `stream-origin-redial` (ids unchanged,
the record `true`) would pass every row. E1 now reads `hop-table-dialed` of
the connect's link 1 `true` and of the accept's 65535 `false`. That is the
reading `SN18` §17's hear rests on (`E357` SPEC §17, consumer 1): an accepted
stream recorded dialed puts a stranger's party into `peers-heard`.

**Mutants.** M9 re-read: the accept passes `stream-origin-dial`. Its link
spends the slot range and is recorded dialed, so E1 reds on the id and the
record, and E2's accept from a table at `next-local` 9223372036854775807 is
made at `next-link` instead of refused. M10 re-read: the connect passes
`stream-origin-accept`, so E1 reds on the id (65535 or above) and the record,
and E2's connect from `next-link` 65535 is made in the local range instead of
refused. Both red sets stay E1, E2. SN-75 adds:

| # | edit | breaks | red set |
|---|---|---|---|
| M15 | `stream-link-accept` calls `node-link-stream` at `stream-origin-redial` | an accepted stream recorded dialed, its ids unchanged; a stranger's party admitted at the hear | E1 |

M15 is a mutant of `stream-link.chiral`, its needle fixed at implement time
and checked once by the front end (§3 step 4). E2's accept is refused in the
local range either way, RT1 reads no record, and §7's rows read loads,
refusals and crossings, which M15 leaves alone; so every row but E1 stays
green. M15 is the next free label after §7's M14. A connect passing
`stream-origin-redial` is not added: its id leaves the slot range, so E1 and
E2 already red it on the same readings as M10, and the census below names it.

**The origin census, owed to `E408`'s SPEC.** The maker cannot tell a
`Sock` from `sock-connect` from one from `sock-accept` (`E357` SPEC §17, a
named limit), so `E408`'s census of the files under `lib/protocol/shrednet/`
naming `stream-origin-dial` or `stream-origin-redial` is the check that a
dial origin is passed only where a `Sock` was connected. This SPEC feeds it
one site: `lib/protocol/shrednet/stream-link.chiral`, def
`stream-link-connect`, one `stream-origin-dial`, after `sock-connect`'s
`conn-r`. `stream-link-accept` names `stream-origin-accept` alone, and the
file names no `stream-origin-redial`. A census pinned per def, not per file,
also reds M9 (a second `stream-origin-dial` in the same file) and M15 (a
`stream-origin-redial` outside `E408`'s `stream-dial.chiral`); a per-file
count reds M15 only. The subjects under `tools/test/samples/e379/` call no
maker and lie outside the census's walk.

**Probes owed**, none run (builds and probes are on hold on this VM): R1c at
Step 1's check with the two origins, reading ids 1 and 65535 and the records
`true` and `false`; `E357`'s Q20 first. Any other reading stops the run.

**Size.** Step 1's defs unchanged (one argument per call), its check root
two `hop-table-dialed` reads more. Step 3 grows by about 6
lines (the fresh table's connect and accept and two reads), the judge by
about 4 (two pins, M15).

**Prior art.** `E357` §17's pins: go-libp2p takes a connection's direction
from the caller that made it and stores it on the connection (LP2PSWARM:367,
:378; LP2PSWDIAL:616, FD-248; GOP2PUPG:146-147, :168, FD-251), and kad-dht
admits to its table only peers it queried (KADDHTGO:608-609, FD-247). This
module is go-libp2p's dial and accept paths: each passes its own direction.
No new fork; Tor's per-channel direction stays unpinned and owed, as §17
says.

**Residue.**

1. The catalog row (`docs/elements/catalog.md:810`) still says
   `node-link-stream at slot false` and `at slot true`; a re-spell to the two
   origins for the session. The ledger row (`docs/elements/ledger.md:632`)
   names neither.
2. `E408`'s SPEC carries the census with this SPEC's one site.
3. `E397`'s R1 rests on these two origins (its §9); its own revisit.

## 12. SPEC re-audit, 2026-11-22: SN-75's amendment

`pipeline-audit` at SPEC level, text only, over §11 and the lines it lists,
against `E357` SPEC §17 and §18 (`:1683` to the end) and its Step 1 (`:186`,
`:193`, `:198`). No probe, no `pack.py` bundle.

- **Citation truth.** Each in-place line carries the change §11 names:
  `:89`, `:105`, `:157`, `:188`, `:193`, `:198`, `:226`, `:241`, `:305`,
  `:325`, `:457-458`. `E357` SPEC `:186` holds `nl-stream`'s `(dialed Bool)`,
  `:193` the stream maker taking `(StreamOrigin node-link-crypto-form)` and
  the tether maker `(slot Bool)`, `:198` `hop-table-dialed` as a reader for a
  module outside the three. The catalog row `:810` and the ledger row `:632`
  read as residue 1 says. FD-247, FD-248 and FD-251 exist
  (`records/findings.md:6920`, `:6932`, `:6971`). FIX: §12's own span into
  `E357` read `:1683-1880`; that file runs to `:1884`, so it now reads to the
  end.
- **Code-forces honesty.** No shape re-decided: the origin of each call is
  `E357` §17's caller table, read against what each def holds (a connected
  `Sock`, an accepted `Sock`). Step 0 (`:157`) confirms `hop-table-dialed`,
  which E1 calls, and the subject rule (`:226`) admits it.
- **Plan sizing.** Step 1's defs change one argument per call, Step 3 adds
  one table to `spt-establish`; each step stays one commit, the leaves'
  build-rule note holds. FIX: §11's size read Step 1 unchanged; its check
  root reads two records more, now said.
- **Gate soundness.** M15 changes E1's record reading and nothing else: the
  local range is shared by redial and accept (`E357` SPEC `:193`), so the id
  holds and E2's refusal at `next-local` 9223372036854775807 holds; RT1 and
  §7's rows read no record. M9 and M10 red E1 on id and record and E2 on the
  wrong counter, their pinned sets unchanged. §6 (`:465`) and §8 (`:735`)
  still say "the slot arguments" in their owed probes; they are records of
  their runs, and §11's probes owed supersede them.
- **Residue.** `E357`, `E397` and `E408` are minted; the catalog re-spell is
  named for the session.

Two FIXes, no FLAG. **PASS**; the status stays `blocked` on
`syscall-custody/SC10` and `--mark audited` is not run. `E357`'s Q20 is owed
before Step 1's check.

## 13. Revisit SN-78, 2026-11-22: the stream column `E408` adds (`shrednet/SN50` question 15)

The trigger is `E408`'s SPEC
(`docs/elements/specs/E408-stream-dial-deployments-declared-unix-SPEC.md`,
committed at `8daccb06`) with `SN50` question 15
(`docs/arcs/parts/shrednet-SN50.md:289`): `stream-protocol` and
`connection-protocol` gain `sock-connect-now` and `sock-peer-cred`, and
`stream-dial.chiral` joins their imports, as `SN29` question 13
(`docs/arcs/parts/shrednet-SN29.md:305`) did for the tether column. `E408`'s
step 4 (`:413-421`) applies what this revisit settles and stops until it
runs; its §2 row (`:97`) reads this SPEC naming neither crossing. Question 14
(`shrednet-SN50.md:288`) sends the other half of the stream clause here:
`stream-link-connect` blocks at a full queue, and this revisit names it or
routes the connect through question 2's crossing. The ruling at
`records/author-calls.md:827` gives each of `E408`'s dial rows a declared
`peer-uid`.

**Verdict: AMEND.** Shape A, the six files, the four defs and their sums,
every clause at this element's build, row C's block on
`syscall-custody/SC10`, and every row and mutant of §4, §6, §7 and §11 hold.
The status stays `blocked`.

**What moved, in place with 968 lines held through `:968`:** the
constraints `:106`; Step 0 `:162`; Step 2 `:215`; §4 C3 `:320`, the mutants'
lead `:325`; §5 `:363`; NC1 `:574`; NC3 `:581`.

**The column, at which build.** `E408` builds after this element (E408 SPEC
`:542-544`), and its step 0 stops unless `E379` has landed. At this build
`sock-connect-now` is undeclared (`E408`'s step 2 lands it in
`lib/ports/sock.port`), `stream-dial.chiral` does not exist, and
`sock-peer-cred` is declared if `E386` has landed but named by no def a
protocol file imports. Taken, §6's rule for the tether column: no clause
lists either crossing; `E408`'s build adds both to `stream-protocol` and
`connection-protocol` and `stream-dial.chiral` to both files' imports.
`pool-bus-protocol` gains neither: `pool-bus.chiral` imports `stream-link`
and not `stream-dial` (§8 fix 3), so no def it loads names them, and NC2's
union still holds with both in stream and connection. Weighed and refused:
listing `sock-peer-cred` now, where `E386` declared it, admits (P5) but pins
a drop-one row as admitted until `E408`, the exception §6 refused for
`sock-accept` in the tether column, and grants nothing a program over these
six files uses.

**What `E408`'s build edits in this gate.** The clauses are read from the
files (NC1, `SN15` decision 3), but C3's import split, NC3's module list and
F3's subject live in the gate, so the build that adds the column also edits:

- C3: `stream-dial` in the import rows of `stream-protocol` and
  `connection-protocol`, in `prog/gate-shrednet-protocol.chiral`.
- NC3: `stream-dial.chiral` in the list.
- F3: `spt-connection` calls one def of each module its file imports
  (Step 3), so it gains one call into `stream-dial`: `stream-dial-uid-pass 0
  0`, a pure def answering `true`, crossing nothing and holding no party.
- NC1: four rows more (stream 9 to 11, connection 21 to 23), 60 in all, each
  dropped crossing refused naming it, since `stream-dial-try` names both
  (E408 SPEC §3 step 3) and `port-gate` judges every global the composite
  loads (row C). No row is pinned.
- M16 in the front end:

| # | edit | breaks | red set |
|---|---|---|---|
| M16 | from `E408`'s build, a `lib` copy whose `connection-protocol.chiral` drops its `stream-dial` import | the base form no longer reaching the dial module | NC1's two `connection-protocol` rows for `sock-connect-now` and `sock-peer-cred`, F3 and so NG6's and NG7's twins, C3 |

M16 runs as M13 does, through Step 4's `JB_LIB` with no compiler build, its
needle the import line, checked once by the front end. NC2 stays green under
it, since `connection-protocol` still lists both. It is the next free label
after §11's M15, and it does not run at this element's build, where the
import does not exist.

**The blocking connect (question 14).** `stream-link-connect` crosses
`sock-connect`, a blocking connect: `timeo` is the socket's send timeout
(`LXAFUNIXC:1574`), and on a full queue a nonzero `timeo` waits for the peer
and restarts (`:1620-1626`). Routing it through `sock-connect-now` would
build this element on `E408`'s floor (its step 2) while `E408`'s step 0
requires this element landed, a cycle in the build order, and it would
change `SN14` decision 8's module past this trigger. Taken: the named limit.
`stream-link-connect` is the one-shot dial a program makes before its loop;
a dial inside the loop, every redial included, is `E408`'s
`stream-dial-step`, which never waits (E408 SPEC §2, K3: the 130th connect
answers `EAGAIN` in under 0.004 ms). §5's deliberately unbuilt line carries
it. `E408`'s C1 (`sock-connect-now` named only in `stream-dial-try`) and this
gate's C2 (`stream-link.chiral` names exactly its four crossings) keep the
two dials apart.

**The declared uid.** The profile forms gain no uid. A `(profile …)` takes
`ports`, `target`, `memory` and `total` clauses (`lib/surface/parse.chiral:822`),
none carrying a value (E347 SPEC `:67`). A protocol is one port set over one
target per program, and a uid is one per peer: two rows to peers under two
uids in one program could not share a per-profile uid. The uid is the row's
datum, `StreamDial`'s `peer-uid` (E408 SPEC §3 step 3), where the prior art
puts an expected identity: libp2p's dial address carries the peer id
(P2PADDR:149), go-libp2p refuses an outbound upgrade without one
(GOP2PUPG:23, :147), and libpq's `requirepeer` is a connection parameter
(PGLIBPQ:2132-2137), all under FD-251 (`records/findings.md:6971`). `E386`'s
non-goal, no carrier into a connection, holds (`SN50` question 10).

**Prior art.** FD-251 for where the expected identity lives, above; FD-65
(`records/findings.md:2114`) for the narrowing set, unchanged. A form growing
at the build of the module that names its crossings is `SN29` question 13's
precedent and §6's. How published event loops treat a unix connect's
`EAGAIN` stays `E408`'s owed survey (E408 SPEC §2). A query of
`records/findings.md` for `EAGAIN` matches FD-97 (`getrandom`) and FD-125
(`mkdirat`), and for `libuv` and `nonblocking connect` FD-248, which names
libuv and Go's poller as not consulted and the completion survey as owed
(`:6941`, `:6943`); none pins a unix connect's `EAGAIN`. `pledge(2)` stays
`SN13`'s owed research.

**Probes owed, none run** (text level; nothing compiled on this VM): at
`E408`'s step 4, Phase 173 with NC1's four new rows, C3's two rows, F3's call
and M16's red set.

**Residue.**

1. `E408`'s step 4 (`:413-421`) targets the two protocol files alone; it also
   needs `prog/gate-shrednet-protocol.chiral` (C3, NC3),
   `tools/test/samples/e379/spt-connection.chiral` (F3) and
   `tools/test/shrednet-protocol.sh` (M16), its check Phase 173 with M16 at
   its pin. For `E408`'s audit; this run does not edit that SPEC.
2. `SN13`'s sets and split (`docs/arcs/parts/shrednet-SN13.md:329-356`) name
   neither crossing nor `stream-dial.chiral`, and `SN14`'s file table
   (`docs/arcs/parts/shrednet-SN14.md:259-271`) names no `stream-dial`; a
   clerical re-spelling for their revisits, as SN-40 took `SN13`'s tether
   row.
3. `stream-link-connect` dials with no expected uid, the shape go-libp2p
   refuses (GOP2PUPG:23) and the position `records/author-calls.md:827`
   closed for `E408`'s rows. That ruling names the dial rows and their
   redials, so whether `stream-link-connect` takes a declared uid, or every
   unix dial a program makes goes through `E408`'s rows, is a fork for the
   author, to be registered in `records/author-calls.md`. Not taken here.
4. `SN50` questions 14 and 15 (`:288-289`) still read `E379` as owed; this
   section answers both.
5. The catalog row (`docs/elements/catalog.md:810`) gains `E408`'s two
   crossings and `stream-dial.chiral` beside `E403`'s, and `E408`'s re-pin of
   the drop-one census. The ledger row (`docs/elements/ledger.md:632`) names
   no column member and stands.
6. A `pipeline-audit` SPEC re-audit of this amendment, §14.

## 14. SPEC re-audit, 2026-11-22: SN-78's amendment

`pipeline-audit` at SPEC level, text only, over §13 and the lines it lists,
against `E408`'s SPEC at `8daccb06` (step 3, step 4 `:413-421`, §2 `:97`,
`:542-544`, K3), `SN50` questions 10, 14 and 15 (`:284`, `:288-289`),
`SN29` question 13 (`:305`), §6's tether rule and §7's NC1 to NC3. No probe,
no `pack.py` bundle, nothing compiled.

- **Citation truth.** Each in-place line carries the change §13 names:
  `:106`, `:162`, `:215`, `:320`, `:325`, `:363`, `:574`, `:581`. Held on
  reading: `LXAFUNIXC:1574` (`timeo` from the send timeout) and `:1620-1626`
  (`-EAGAIN`, then `unix_wait_for_peer` when `timeo` is nonzero);
  `lib/surface/parse.chiral:822` (the four clauses); E347 SPEC `:67`;
  P2PADDR:149, GOP2PUPG:23 and :147, PGLIBPQ:2132-2137, FD-251 at
  `records/findings.md:6971`; §8 fix 3's `pool-bus` importing `stream-link`
  (`:695`); `SN14`'s file table `:259-271`; the ledger row `:632` naming no
  crossing. FIX: §13's prior art said the findings queries for `EAGAIN`,
  `nonblocking connect` and `libuv` matched FD-97 alone; they also match
  FD-125 and FD-248, neither pinning a unix connect's `EAGAIN`, now said.
  `E408` SPEC §2's prior art makes the same claim; for its audit.
- **Code-forces honesty.** No shape re-decided. The column follows `SN50`
  question 15 and §6's rule; question 14 offered the named limit or the
  reroute, and the reroute's cost is a build-order cycle readable from
  `E408`'s step 0 and §5. The uid's home is `SN50` question 10's (the uid in
  the dial entry or its row) and the parser's clause list.
- **Plan sizing.** No step of §3 changes size: Step 0 gains two absence
  checks, Step 2 a sentence. The gate edits fall in `E408`'s step 4, whose
  target list residue 1 reports short.
- **Gate soundness.** M16 edits a named file and pins a red set: the import
  dropped leaves `sock-connect-now` and `sock-peer-cred` listed by
  `connection-protocol` and named by no def it loads, so their NC1 drop-one
  rows admit; `spt-connection`'s call into `stream-dial` no longer resolves,
  so F3 and the twins that are F3 red; C3 reds on the import row. NC2 holds,
  both crossings staying in both lists. A clause missing either crossing at
  `E408`'s build is refused at load (row C's `port-gate` over
  `stream-dial-try`), so L1 and RT1 guard it with no new mutant. M16 runs from
  `E408`'s build only, stated.
- **Residue.** `E386`, `E403` and `E408` are minted; no roster row is named
  that does not exist. Residue 3 is a fork for `records/author-calls.md`,
  surfaced and not taken.

One FIX, no FLAG. **PASS**; the status stays `blocked` on
`syscall-custody/SC10` and `--mark audited` is not run.
