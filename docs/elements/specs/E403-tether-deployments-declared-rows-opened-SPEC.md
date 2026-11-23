---
element: E403
slug: tether-deployments-declared-rows-opened
title: "**The tether: a deployment's declared rows opened, kept open and counted, over a nonblocking AF_INET client**"
design: arcs/parts/shrednet-SN29.md
status: audited
updated: 2026-11-22
---

# E403 SPEC: **The tether: a deployment's declared rows opened, kept open and counted, over a nonblocking AF_INET client**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN29.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written text-level at `HEAD` `c0f407f3`. Builds and probes are on hold on this
VM: no compiler ran, no probe ran, and `tools/contain/contain.sh` was not
invoked. Every measurement below is a measure-first step for a later run, and
no row reads measured. `lib/`, `prog/` and `tools/test/run-tests.sh` are clean
against `HEAD` for the files this SPEC names.

⚑ *Said until 2026-11-22: **Blocked** by R1 and R2 in §2, the listeners'
numbers and the wake's timeout.* The design's revisit SN-41 answers both
(`docs/arcs/parts/shrednet-SN29.md` §9): the listeners are `LSock` handles
lent to the wake, which builds its cell from them at the TAL floor, and the
wake's timeout takes the tether module's next instant. Each answer leans on
an `E357` follow-on, landed in text by SN-44, that step 0 reads; §6 and §7 carry what the answers settle.

## 1. Deliverable

- **After this runs:** a program declares its tethers as a
  `(List (Tether tether-crypto-form))` of literals, `tether-open`, given the node's own `E385` party, turns them
  into a held vector (refusing a row by index for an octet above 255, a connect
  row at `0.0.0.0`, or a declared id repeated across rows), and each
  `tether-step` at `now` finishes pending connects with
  `sock-connect-finish`, starts due ones with `sock-connect-start`, accepts on
  listeners below a room of 16, hands every connected or accepted `Sock` to
  `node-link-tether` at the local range, and rewrites the row's previous id to
  the new one in the program's way list and in the first hop of the table's
  `joined` and `joined-gated` routes, rewriting no record of a failed give (⚑ §11, SN-62: `E381`'s seventh field, passed through). A drop reconnects on a wait from one
  tether beat doubling to 1024 beats, halved once per 1024 beats a link stayed up before the doubling, each try put off by the row's constant share of its wait, and a connect's deadline the larger of 64 beats and that wait. ⚑ *Said until 2026-11-22: "reset after a link stayed up 64 beats", no share, the deadline 64 beats (SN-59)*
  The wake closes an `nl-tether` silent for 64 tether beats. Neither crossing
  waits: start opens `SOCK_STREAM | SOCK_NONBLOCK | SOCK_CLOEXEC` and connects
  once, finish connects again and reads the kernel's answer, refusing a local
  address equal to the remote. Phase 186 judges it.
- **Chosen shape:** C, M2, T2, L1 (design §5, `docs/arcs/parts/shrednet-SN29.md:255-259`):
  start and finish over the kernel's own completion read (`:162-180`); a
  declared id no live tether takes, relinked at every open (`:191-202`,
  question 6 at `:298`); establishment state in the tether module's own linear
  value beside the table (`:226-232`); a silence bound on the tether arm
  (`:236-246`, question 8 at `:300`). The module's contents are `:261-289`;
  the canonical values are questions 7 to 9 (`:299-301`); every tether link
  takes the local range (question 19, `:311`). One element (`:358-361`).
- **Non-goals:** the AF_INET listener (`native-protocol/N3`, question 5,
  `:297`); `E129`'s blocking client, which stays the HTTP path
  (`lib/protocol/http.chiral:441`) with its three classes reported to
  `sys-face/SF18` (question 14, `:306`); a `getsockopt(SO_ERROR)` crossing
  (question 2); TCP keepalive (Shape L2); jitter drawn from entropy (question 7's
  share is a per-row constant and needs no `E215`); a peer's address in any type (question 17); an onward step
  onto a tether (question 16); the `tether-protocol` and `connection-protocol`
  columns, whose edit is `E379`'s revisit (question 13, `:305`); the seal
  (`shrednet/SN30`); a pairing that tells a declared peer from a stranger
  (`shrednet/SN34`).

## 2. What the code forces

`E357`, `E381`, `E379`, `E356` and `E347` are SPECs with nothing built:
`lib/protocol/shrednet/` does not exist. Their rows below read the SPEC text as
it stands at `c0f407f3`. `E357`'s SPEC is under a revisit that adds the local
range's counter (`docs/arcs/parts/shrednet-SN18.md` §12 residue 1,
`:1013-1022`); its text already reads `next-local` and the makers' `(slot
Bool)` (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:191`,
`:193`), and step 0 re-reads both.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the porttype, `lib/ports/sock.port:19-20` | a third porttype beside `Sock` and `LSock` on port Shard 8's precedent (question 3, `:295`) | `(porttype Sock)` `:19`, `(porttype LSock)` `:20` with its "same wire, different protocol state" comment | agrees: `(porttype CSock)` after `:20`, LSock's spelling pattern, "a connecting socket: same wire, a third protocol state" |
| the carrier, `lib/lowering/compile-front.chiral:42-50` | not in the design | `porttype-word?` is a closed list of six names; a porttype outside it has no carrier and "any def whose arg/return/data-field is one of them is silently dropped" (`:38-39`) | **constrains:** `"CSock"` joins the list. This file is in `prog/compiler.prog`'s closure, so step 2 owes generations. The design's size line, "no compiler generation" (`:376`), does not hold for the floor |
| the sums, `sock.port:25-61` | a start sum (pending with the socket, err with the errno) and a finish sum (connected with a `Sock`, pending with the socket back, err with the errno) | sums at `:25-61`; `SendFdR` carries `(errno I64)` positive (`:57`, `sfd-err 22`); `ConnR`'s `conn-err (msg Str)` drops the errno (`:36-38`) | agrees: `ConnStartR` (`cs-pending`, `cs-err`) and `ConnFinishR` (`cf-sock`, `cf-pending`, `cf-err`), the errno positive as `SendFdR`'s, after `:61`. Both are boxed (each constructor has one field), tags in declaration order |
| the externs, `sock.port:63-83` | two externs | `sock-accept` is `(=> (1 l LSock) AccR)` at `:74`; `lsock-close` `(=> (1 l LSock) Unit)` at `:75` | **constrains:** three. A `CSock` abandoned at its deadline is linear and owes a close (the position row "a connecting socket's descriptor leaked", design `:343`), so `csock-close (=> (1 c CSock) Unit)` joins the two, routed to `nb-sys-close` as `lsock-close` is (`crossing-wraps.chiral:55`). Finish takes the row's address as its second argument: it connects again and compares against it. The design counts two externs and two table rows (`:365`), and question 13's column (`:305`) lacks `csock-close`; both carry to `E379`'s revisit (§5) |
| the client floor, `lib/lowering/tal/sys.chiral:1126-1137`, `:1227-1260` | `nb-sys-socket` (41) and `nb-sys-connect` (42) reused, two fused bodies on `nb-sock-connect-in-t`'s shape | both helpers are value-in, rax-out, 3 arguments; `nb-sock-connect-in-t` is ti-call only, `ti-tcase` on the sign, close on error, the fd word as the handle (`:1254-1256`) | agrees. The bodies issue no `ti-sys`, the reason `:1115-1122` gives |
| start's return, design question 4 (`:296`) and `LXAFINETC:675-690`, `:703-704` | `-EINPROGRESS` always; "a measured `0` adds the arm at the SPEC" | the kernel sets `err = -EINPROGRESS` after `connect` queues (`LXAFINETC:690`) and returns before any wait at `timeo` 0; a `DEFER_CONNECT` socket may answer 0 (`:683-684`) | **constrains:** start reads `0` as pending too, so no arm is added whatever K1 measures. Finish then meets `-EISCONN` (`:656-657`) and runs the same local-address compare as on `0` |
| finish's reading, `LXAFINETC:652-663`, `:719-737` | `-EALREADY` pending, `0` or `-EISCONN` connected, else the errno | as assumed; a failure resets the socket to `SS_UNCONNECTED` (`:734`) and leaves it open | agrees: every error arm closes the socket before answering |
| the address guard, `LXAFINETC:640-649` | each body checks 16 bytes and family 2 first | `pack-sa-in` writes the family with `pack-u16 2`, little-endian (`lib/protocol/inet.chiral:36-46`); `nb-unpack16` reads a u16 LE (`lib/lowering/tal/bytes.chiral:246-255`); `nb-sa-un-ok-t` answers 1 or 0 (`sys.chiral:1294-1326`) | agrees: `nb-sa-in-ok` on `nb-sa-un-ok`'s 1-or-0 form. A refused start answers `cs-err 22` with nothing opened; a refused finish closes the `CSock` and answers `cf-err 22`, the sum's error arm holding no socket |
| the self-connect compare, design question 10 (`:302`) | `getsockname` and an equality with the row's address and port | `nb-beq-go cell-a cell-b i n` compares bytes `i` to `n - 1` and answers `true` at tag 0 (`bytes.chiral:79-100`) | agrees: bytes 2 to 7 (port and address) of the local cell against the row's cell |
| the self-connect's errno | "refuses equality … closing the socket" | the sum's arm carries an errno and the kernel gives none for this case | **constrains:** `cf-err 99`, `EADDRNOTAVAIL`, the answer `__inet_hash_connect` gives when it finds no usable local port (`LXINETHASHC:1093`). Its value is an owed pin (step 0) |
| fresh cells, `bytes.chiral:772-775` | not in the design | "ti-bnew does not zero its payload"; `sys.chiral:1149-1150` calls it zero-filled, which `E386`'s SPEC measured false (E386 SPEC `:59`) | **constrains:** `nb-sock-connect-done` writes the local cell and the length cell with `nb-put-u32` before taking their addresses, and takes each `ti-bptr` after its last `ti-bnew` (E386 SPEC `:61`) |
| `getsockname` (51) | `E386`'s helper, landed by whichever builds first (question 10) | `nb-sys-getsockname-t` and the manifest row 51 are spelled in E386 SPEC `:268-271`, `:68`; neither is in `lib/` | **constrains:** step 0 reads whether `E386` landed; if not, step 2 adds the helper and row with E386's exact spelling, and `E386`'s step 0 re-reads them |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-70` | two rows | `"nb-sock-connect-in"` at `:53`, `"lsock-close"` at `:55`, the `nil` run at `:70` | agrees with three rows after `:55`; `:70` gains three `)` |
| the E76 permit, `lib/lowering/tal/target-linux.manifest:20-76` | no new row | rows 41, 42 at `:51-52`, `nb-sys-accept4` at `:55`, the `(nil)` run at `:76` | agrees when `E386` has landed; else row 51 after `:55` and `:76` gains one `)` |
| `sys-lib`, `sys.chiral:3156-3199` | not in the design | `(cons nb-sock-accept-t` at `:3178` | agrees: four entries after `:3178` (five with the helper), the closing run gaining as many `)` |
| the syscall map, `tools/syscall-map/syscall-map.py`, `docs/definitions/syscall-map.md` | not in the design | the generator's regex misses every `TIFn` (PRB-232, `records/lenses/problems.md:3059`); `E199` and `E386` edit by hand (E386 SPEC `:73`) | **constrains:** the three externs' entries by hand, no regeneration |
| other units on the same files | not in the design | `E386`, `E339` and `E356` add sums, externs, rows and `sys-lib` entries to `sock.port`, `sys.chiral`, `crossing-wraps.chiral` and the manifest (E386 SPEC `:74`) | **constrains:** one lib-touching build in flight; a fixpoint on an older base re-run on `HEAD` before it lands; each closing run gains this element's own count over `HEAD`'s |
| the land re-pins, `c0cdbb64` | not in the design | routines joining `sys-lib` moved `prog/gate-region-buffer.chiral`'s `@Q@` pin and `tools/test/samples/e39/corpus.tsv` (E386 SPEC `:75`) | **constrains:** both re-pinned at land with a dated comment |
| the link maker, E357 SPEC `:193` | `node-link-tether` taking the range from its caller | `(slot Bool)`: at `false` the local range from `next-local`, refused only at `I64`'s largest value, with the `Sock` back on `node-link-refused` | agrees: every tether open passes `false` (question 19). Step 0 re-reads the head after `E357`'s revisit lands |
| the table's boundary, E357 SPEC `:1094-1097` (C3) | the relink in `hop-table.chiral` | the token `hop-table` as a constructor or case arm occurs only in `hop-table.chiral`, `sock-link.chiral` and `pool-bus.chiral` | agrees: `tether.chiral` reads links through `hop-table-link` (`:198`) and calls the relink def; it never cases the table |
| the relink over maps, `lib/prelude/map.chiral:19-175` | "one relink over the two maps" | `Map` is `mtip` or `mnode l k v r h`; the module holds `m-fold`, `m-insert`, `m-delete` and no map over values | **constrains:** `hop-table-relink` rewrites both maps structurally, `mnode` to `mnode` with each key and height kept, so no comparator is called and the tree's order is unchanged. ⚑ §11 (SN-62): `failed-links`, the seventh field `E381` adds (E381 SPEC `:171`), is keyed by link id and passed through unread; a record ends with its link and follows no relink, so no third map is rewritten |
| the routes, `lib/prelude/route.chiral:21-22`, E381 SPEC `:165-171` | the first hop of each joined route | `Route` is `route-of first rest`; `joined` maps to `(Route (Hop r))`, `joined-gated` to `(List (Pair (Grant g) (Route (Hop r))))` | agrees: a first hop `hop-tether old` becomes `hop-tether new`; every other hop is left |
| the way list, E381 SPEC `:166`, `:212-217` | `w-tether` rewritten in the program's list | `Way` is `w-held`, `w-bus`, `w-peer`, `w-tether (link I64)`; `hop-table-way` serves `w-tether t` when `hop-table-link t` answers the tether arm | agrees: `tether-relink-ways` in `tether.chiral` cases `Way`, a type outside C3 |
| where the wake lives, E357 SPEC `:206`, `:214` | "`hop-table.chiral` gains … the silence close in the wake" (`:287-289`) | `hop-table-wake` is in `sock-link.chiral`; the pure readers (`node-link-hear`, `node-link-tail`) are in `hop-table.chiral` (`:200`) | **constrains:** the `LinkWire` field and its set by a decoded frame go in `hop-table.chiral`; the first-wake start, the withheld-read set and the close go in `sock-link.chiral` |
| the instant's set, E357 SPEC `:200` | "set where the wake hears" | `node-link-hear` decodes and queues; its head takes no `now` in the SPEC text | **constrains:** `node-link-hear` takes `now` and sets `heard` when a frame decodes; step 0 reads the landed head and its call sites |
| `LinkWire`, E357 SPEC `:184` | a new field | twelve fields, `t0` set by the first wake (`:193`, `:214`); every `link-wire` pattern binds every field (E381 SPEC row B, `:65`) | **constrains:** `(heard I64)` after `last`; a binder at every `link-wire` pattern and constructor in the three modules and `E357`'s samples, counted at step 0 |
| the silence bound's home, design question 12 (`:304`) | the bound, cap and room as defs in `tether.chiral` | the wake in `sock-link.chiral` reads the bound; importing `tether.chiral` there loads the tether crossings into every stream program, and `port-gate` judges every global a composite loads (E379 SPEC row C, `:88`) | **constrains:** `node-link-silence-beats` (64) is a def in `hop-table.chiral`, a module that crosses nothing, and `tether.chiral` reads it for the deadline's floor (the halving reads the cap, SN-59). The room (16) is a def in `tether.chiral`. ⚑ The cap (1024) and the three pacing helpers are defs in `hop-table.chiral` under link names for the same reason, since `E408`'s `stream-dial.chiral` paces on them (§15). *Said until 2026-11-22: the cap a def in `tether.chiral`.* Question 12's substance, a def and no profile value, holds |
| the beat's length, E347 SPEC `:156-161` | 64 ms at `k` 6 | `beat-span k` and `beat-canon-tether` (`beat-fixed 6`) | agrees: every instant in beats is multiplied by the tether plan's span; step 0 takes the landed accessor's spelling |
| the held state's fields, design `:269-272` | down (previous id, next try, failures), connecting (socket, deadline), up (link id, came up), listening (`LSock`, ids accepted) | the transitions the design states read more: a connect relinks from the row's previous id (`:276-278`), a connect failure doubles the wait to the cap (`:299`), an up link's drop halves the wait once per whole cap span it stayed up before doubling it, each try is put off by the row's share, and a connect's deadline is the larger of the bound and the wait (`:299-300`, design §12); the share's bytes are the node's own party digest through `E385`'s `party-mark`, `mark-digest-get` and `mark-digest-bytes` (E385 SPEC `:201`, `:228-232`; byte 0 the low byte, `:177`), read by `bget` | **constrains:** connecting also holds the previous id and the wait, up holds the wait; each entry holds its row's packed address, declared id and share; `tether-open` takes the party, so `E403` builds after `E385`. ⚑ *Said until 2026-11-22: a failure count doubled, reset after the bound up (SN-59)* |
| a listen row's failure | not in the design | `N3`'s listen answers `LisR` (question 5); the design names no listen-failure arm | **constrains:** `tether-open` refuses the row by index, closing every listener it opened first, the open's one refusal path. Confirmed by the design's revisit (design `:275`, §9) |
| the listener's readiness, design `:279-283` and question 9 (`:301`) | the listeners' `LSock` handles lent to the wake in a linear vector in row order, handed back with a ready mark each, a listener at its room kept in its entry (design §9) ⚑ *said until 2026-11-22: a listener whose number reads ready accepts once; listeners' numbers handed to the wake as its caller's numbers* | no crossing answers an `LSock`'s number: `sock-fd-number` took a `Sock` until SN-43 removed it, `sock.port`'s `LSock` crossings are `sock-accept` and `lsock-close` (`:74-75`). `records/author-calls.md:755`, ruled (b) 2026-11-22: *"the table holds the handles and no descriptor integer leaves the TAL floor"*. `E357`'s wake built its cell from `sock-fd-number` integers through `poll-fds` under the same ruling, until SN-43 and SN-44 moved it onto `E356`'s `sock-poll` over `PollSocks` and `PollLSocks` (E356 SPEC `:695`, `:1068-1070`; E357 SPEC `:214`, §16); the floor-built precedent is `poll2` (`sock.port:80`, `nb-pollfd-fill-t` at `sys.chiral:313-317`) | **constrains** (R1 answered): `tether.chiral` holds no number; the cell from handles is `sock-poll`'s, the listeners riding `PollLSocks` through the wake (`E357`'s follow-on (a), landed in text by SN-44; §6, §7), and step 0 confirms it built |
| the wake's timeout, E357 SPEC `:214`, row I (`:98`) | `tether-step` answers the module's next instant, and the wake's timeout is the least of its links' next beats and that instant (design §9) ⚑ *said until 2026-11-22: the tether module runs once per wake, so finish is called each beat* | the timeout is "the earliest next instant over every arm less `now`", over links alone; the wake takes the caller's numbers and no caller instant ⚑ *until SN-44: the wake now takes `(Maybe I64)` beside `PollSocks` and `PollLSocks` (E357 SPEC `:214`)* | **constrains** (R2 answered): the instant is computed in `tether.chiral` and the minimum in the wake, `E357`'s follow-on (b), landed in text by SN-44: `next` is handed as the wake's `(Maybe I64)` (§6, §7); step 0 confirms it built |
| the `Quad` census, the catalog's gate | `Quad` only in `inet.chiral`, `http.chiral`, `tether.chiral` and manifests | `git grep -w` finds `quad` or `pack-sa-in` in `prog/samples/e129_pack_sa_in.prog`, `e129_parse_quad.prog`, `e129_sock_connect_in_refused.prog`, `e130_parse_url.prog` and `e200-coverage-composite.prog` | **constrains:** the census reads `lib/` and every `.manifest`; conformance samples under `prog/samples/` and `tools/test/samples/` are outside it |
| the crossings census | every def naming a tether crossing in `tether.chiral` | the crossings are declared in `lib/ports/sock.port` and lowered in `lib/lowering/tal/`; the floor rows' fixtures call them directly | **constrains:** the census reads `lib/` and `prog/` outside `lib/ports/` and `lib/lowering/`, for `sock-connect-start`, `sock-connect-finish`, `csock-close` and `N3`'s listen. `sock-accept` and `lsock-close` serve the stream column too (E379 SPEC `:170-196`) and are outside it |
| the clock, `records/author-calls.md:754` (unreviewed) | `tether-step` at `now` | how a `Clock` is obtained is unruled; `hop-table-wake` and `tether-step` both take `now` as an `I64` | **constrains:** the gate's subjects pass synthetic instants to `tether-step` and `hop-table-wake` and never read a clock, so no row waits on `:754` |
| a subject's output, E379 SPEC row I (`:94`) | not in the design | a root under a protocol form prints nothing, since `write-fd`, `put` and `exit` are in no column | **constrains:** this gate's subjects import the modules with no protocol form and print their rows; a root under `tether-protocol` is `E379`'s fixture |
| names, `E342` (`docs/arcs/parts/shrednet-SN41.md:268-270`) | every new name free | `git grep -w` over `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile` at `c0f407f3` finds no site for any name in §3; none has a component `port`, `host`, `seal` or `emit`, and none is a reserved bare word | agrees. The names defined outside `lib/protocol/shrednet/` (the porttype, the two sums and their arms, the three externs, the `nb-` bodies) join `E342`'s outside file at step 2 |
| the phase, `tools/test/run-tests.sh:441` | number unpicked | `run_phase` lines reach 165; SPECs claim through 185 (`E389` at `docs/elements/specs/E389-type-level-content-lowers-by-SPEC.md:254`); nothing names 186 (grep of `docs/`, `records/`, `tools/`, `.planning/`, `prog/`, any case) | **constrains:** Phase 186, re-grepped at step 0 |
| the gate's form, `records/author-calls.md:546` | a native judge and fixtures | a judge is a raw `.chiral` module with no `extern`, built by `tools/test/judge.sh`; `E338`'s socket gate is the precedent (`prog/gate-sock-listen.chiral`, `tools/test/sock-listen.sh`, `tools/test/samples/e338/`), each mutant one `edit_def` refused unless one line changes (`sock-listen.sh:17-25`); `E386`'s front end takes a list of edits for a mutant spanning two defs (E386 SPEC `:78`) | **constrains:** `prog/gate-tether.chiral`, `tools/test/tether.sh`, fixtures in `tools/test/samples/e403/`; MA edits two defs |
| a two-program row, E386 SPEC `:81`, `:174-224` | "two programs over a loopback tether" | no extern forks a program by number; `E386`'s rows sequence processes by `/bin/sh -c` scripts and a FIFO | **constrains:** the front end starts each program, sequenced by FIFOs, as E386 does |

- **Constraints carried into §3:** `CSock` in `porttype-word?` and the
  generations that follow; three externs, `csock-close` routed to
  `nb-sys-close`; finish's second argument; start reading `0` as pending;
  `cf-err 22` with the `CSock` closed on a refused guard; `cf-err 99` on a
  self-connect; cells written before their addresses, each `ti-bptr` after the
  last `ti-bnew`; the getsockname helper by whichever of `E386` and this lands
  first; the insertion points and closing counts above; the syscall map by
  hand; one lib build in flight; the land re-pins; `node-link-tether` at
  `false`; the relink in `hop-table.chiral`, structural over the maps, ⚑ keyed by arm and id (§15);
  `heard` in `LinkWire`, `node-link-hear` taking `now`, the close in
  `sock-link.chiral`; `node-link-silence-beats`, ⚑ the cap and the pacing helpers (§15) in `hop-table.chiral`; the
  held state's added fields; a listen failure refused by index; the two
  censuses' scopes; synthetic instants; subjects outside any protocol form;
  Phase 186; FIFO-sequenced programs.
- **Refusals:** none standing. ⚑ *Said until 2026-11-22: R1 and R2 below,
  the SPEC `blocked`.*
  - **R1, the listener's readiness.** The design's `tether-step` accepted on
    "a listener whose number read ready" and handed "the listeners' numbers …
    to the wake as its caller's numbers, a listener at its room left out"
    (`docs/arcs/parts/shrednet-SN29.md:279-283`, question 9 at `:301`). No
    crossing answers an `LSock`'s number, and the author's ruling of
    2026-11-22 (`records/author-calls.md:755`, (b)) refuses the projection
    that would. The same ruling stands against `E357`'s `(List I64)` caller
    numbers and `E356`'s `sock-fd-number` (removed by SN-44 and SN-43), which `E379`'s SPEC already names
    as input to a revisit (row J, `:95`). Answered by the design's revisit
    (§9 there): the listeners stay `LSock` handles, lent to the wake in a
    linear vector and handed back with a ready mark each, the cell built at
    the TAL floor by `E356`'s `sock-poll`, which `E357`'s wake calls (follow-on (a)); §6, §7 here.
  - **R2, the wake's timeout.** Question 1 meets `POLLIN` alone "by calling
    `finish` per wake" (`:293`), and the module's next tries, deadlines and
    accepts run only when the program's loop comes back from the wake. The
    wake's timeout is built from links' beats alone (E357 SPEC `:214`). A node
    whose table holds no link yet (its first dialled tether pending, or only a
    listener) has no beat, and no instant of the tether module reaches the
    poll. Answered by the design's revisit: `tether-step` answers the
    module's next instant and the wake's timeout is its minimum with the
    links' next beats, `E357`'s follow-on (b); §6 here.
  - Both answers wait on `E357`'s revisit against `:755` (design §9, "What
    `E357` owes"); (a) and (b) landed in text (SN-44, §7), step 0 confirms them built, and the SPEC is
    `draft` for a SPEC-level re-audit of §2's two rows, step 4 and §6.
    answer is carried into §2's last two rows and step 4.

### Measure-first (owed before step 2; nothing here is measured)

Each probe runs through `tools/contain/contain.sh` at its fixed cap, one heavy
job at a time, as `E386`'s were taken (raw syscalls from a scratch harness,
E386 SPEC `:84-86`). The result lands in this subsection as a dated block, and
a reading that differs from the expectation stops the build and returns to the
session.

| probe | reads | expected (from the pin) | feeds |
|---|---|---|---|
| K1 | a nonblocking AF_INET connect to a loopback listener, and to a closed loopback port | `-EINPROGRESS` both (`LXAFINETC:690`, `:703-704`) | §2 start's row; F1 |
| K2 | finish against a listener whose accept queue is full | `-EALREADY` on every call until the deadline (`LXTCPINPUTC:7272-7275`) | T6 |
| K3 | finish after a refused connect | `-ECONNREFUSED`; the socket open until closed (`LXAFINETC:732-737`) | F2 |
| K4 | finish on an established socket, then a third connect | `0`, then `-EISCONN` (`:719-728`, `:656-657`) | F3 |
| K5 | a family-0 address to connect on a pending socket, unguarded | the pending connect disconnected (`:640-649`) | MA's reading |
| K6 | FD-239's self-connect script through start and finish | a try that lands answers `0` or `-EALREADY` then `0`, local equal to remote (`records/findings.md:6783`) | F5 |
| K7 | start's socket across an `exec` | absent from the child's descriptors (`O_CLOEXEC`, `LXASMFCNTLH:63`) | F6's reading by `fcntl` |
| K8 | a stream link's missed-beat count across K2 | unchanged | T6 |
| K9 | `N3`'s listener rebinding beside its old connections in `TIME_WAIT`, and without `SO_REUSEADDR` | rebinds; refused without (`LXINETCSKC:169-175`, `:568-569`) | T2 (an `N3` reading) |
| K10 | the seventeenth stranger with 16 accepted, on the measured 6.12.115 | pending in the kernel's queue; `ListenOverflows` rising once the backlog fills (`LXTCPINPUTC:7272-7275`, changed between 6.12.109 and 6.12.115 per `records/findings.md:6798`) | T5 |
| K11 | the silence bound on a loaded loopback with an idle peer | the idle peer kept at 64 beats under load | step 6's measure row |
| K12 | a relinked row's way serving at its new id | after build, as T2 | T2 |
| K13 | the backoff's intervals | after build, as T3 | T3 |
| K14 | a connect to `0.0.0.0:P` on this kernel | reaches the loopback with a local address unequal to the row's (`net/ipv4/route.c`, unpinned) | T7's `0.0.0.0` refusal |
| K15 | peak memory at the room (question 9) | read from `contain.sh`'s peak line during T5 | §4 |

**Pins owed** (a `research` run writing an `FD` row, before step 2): the errno
values `EINPROGRESS` 115, `EALREADY` 114, `EISCONN` 106, `ECONNREFUSED` 111,
`ECONNABORTED` 103, `EADDRNOTAVAIL` 99, `EINVAL` 22
(`include/uapi/asm-generic/errno.h` and `errno-base.h`); `SOCK_NONBLOCK` equal
to `O_NONBLOCK` (`include/linux/net.h`; `O_NONBLOCK` is `00004000` at
`LXASMFCNTLH:39`, `O_CLOEXEC` `02000000` at `:63`, so the type word is
1 + 2048 + 524288 = 526337); `include/net/sock.h` (`sock_sndtimeo`,
`sock_error`); `net/ipv4/route.c` (a connect to `0.0.0.0` routed to the
loopback). Each at `v6.12.109`, the tag FD-237 and FD-239 pin, with the
6.12.115 diff those rows carry.

### Prior art

The kernel is the authority this fork rests on and it is pinned: FD-237 and
FD-239 (`records/findings.md:6741`, `:6783`) carry `LXAFINETC`, `LXINETCSKC`,
`LXINETHASHC`, `LXTCPINPUTC` and `LXTCPIPV4C` at `v6.12.109`. FD-239 explains
the self-connect: a loopback connect to the socket's own port lands only when
the source port picked is that port, a simultaneous open against itself
(LXTCPINPUTC:6655-6669). SN-32's prior art for the id ranges stands (Tor's
circuit ids split by opener, QUIC's rising connection-id sequence, FD-53,
`records/findings.md:1323`). How published event loops complete a nonblocking
connect and pace reconnects (libuv, Go's poller, WireGuard's handshake retry)
is pinned nowhere: a grep of `records/findings.md` at `c0f407f3` for
`nonblocking connect`, `non-blocking connect`, `EINPROGRESS`, `backoff`,
`reconnect`, `SO_REUSEADDR`, `SYN flood`, `slowloris`, `libuv`, `netpoll` and
`happy eyeballs` found none, and `keepalive`'s two hits are GHC primops and
NDN's Interest lifetime. That survey stays owed research (design `:109-115`);
no row of this SPEC leans on it. ⚑ *Its pacing half is now FD-248 (`records/findings.md:6932`), on which the wait, the share and the deadline lean (§9); the completion half stays owed. Said until 2026-11-22: the whole survey owed*

## 3. Change plan (ordered, commit-sized)

Steps 0 to 2 are the floor; 3 to 5 the modules; 6 the gate; 7 the land. Step 4
carries R1's and R2's answers (§6) and waits on `E357`'s follow-ons (a) and (b). Every
`lib/` step is serial with every other lib-touching build in the tree.

### Step 0: re-read and measure (writes nothing)
- **Phase:** grep `tools/test/run-tests.sh`, `docs/`, `records/`,
  `.planning/`, `prog/` and `tools/test/*.sh` for `run_phase 186` and
  `Phase 186`; a claim moves the gate to the next free number and §4 follows.
- **Landed:** `E357` with `SN18` §12 residue 1's local counter, `E381`,
  `E379`, `E356`, `E347`, `clock/TI2` and `native-protocol/N3`, the design's
  order (`:377-380`); stop on any missing. From each, read by name: the head
  of `node-link-tether` and `node-link-hear`, every `link-wire` pattern and
  constructor site (count them), `NodeLinkPlan`'s beat field, `hop-table-link`
  and its arms, `hop-table-way`, the `joined` and `joined-gated` fields, ⚑ `failed-links`, `hop-table-fail` and its three arms (§11), the
  wake's (`hop-table-wake`'s) `(Maybe I64)`, `PollSocks` and `PollLSocks` arguments and the `PollLSocks` with marks its result answers (E357 SPEC `:214`, §16; §7 here; stop on either missing), `E347`'s span accessor, `E356`'s `sock-poll`, `PollLSocks`, `pl-nil` and `pl-cons`, its
  `Sock` link crossings as `:755`'s revisit leaves them, and `N3`'s listen
  extern with its constants (`SOCK_NONBLOCK`, `SO_REUSEADDR`, a backlog, the
  16-byte guard; question 5). Record whether `E386` landed the helper and
  row 51.
- **Anchors:** no site for any name below in `lib/` or `prog/`;
  `E342`'s outside file re-read.
- **Base reading:** each floor fixture of step 1 compiled with today's
  `bin/chirality-bin` refuses with an unknown extern; record the text. This is
  M0's red set.
- **Probes and pins:** K1 to K10 and K14 above, and the owed pins, before
  step 2. K11 to K13 and K15 run after step 6.
- **Size:** S.

### Step 1: the floor fixtures
- **Target:** `tools/test/samples/e403/`, each a root importing
  `prelude/prelude`, `ports/ports` and `protocol/inet`, with
  `(def compile-main (=> I64 I64) …)` returning 0, every arm discharging every
  live handle, printing `<row> got <arm> <fields…>` per crossing read and
  `<row> ok` or `<row> red <n>` per row, each header stating its rows and why
  each discriminates (`tools/test/samples/e338/listen-ok.prog:1-27`). The
  lowest free descriptor is read as E386's fixtures read it, `(fcntl 1 0 0)`
  closed through `adopt-fd` and `fd-close` (E386 SPEC `:190-192`).
  - `start-closed.prog`, rows F1, F2: the port `P` from `./port` (free, picked
    by the front end); start to `127.0.0.1:P` answers `cs-pending`; finish in
    a tail-recursive loop, bounded, until it leaves `cf-pending`; F2 reads
    `cf-err 111`. Descriptor counts equal before and after (D1).
  - `guard.prog`, row F4: start with a 15-byte cell answers `cs-err 22` and
    the lowest free descriptor is unchanged; start to a closed port, then
    finish with the same 16 bytes but family 0 answers `cf-err 22` and the
    descriptor is closed.
  - `self.prog`, row F5: FD-239's loop through start and finish to
    `127.0.0.1:P`, `P` of the low end's parity of
    `/proc/sys/net/ipv4/ip_local_port_range` (`records/findings.md:6783`, the
    element line's correction of E386), a `cf-err 111` trying again, up to
    1,000,000 tries; F5 reads `cf-err 99` on the try that landed, and D1.
  - `flags.prog`, row F6: start; on the descriptor it took, `(fcntl k 1 0)`
    (`F_GETFD`) reads `FD_CLOEXEC` and `(fcntl k 3 0)` (`F_GETFL`) has bit
    2048 set; `csock-close`; D1.
  - `listen-pair.prog`, row F3 (after `N3`): the front end starts `N3`'s
    listener fixture; start and finish to it until `cf-sock`; one byte each
    way; `sock-close`.
- **Size:** M, about 300 lines.

### Step 2: the floor (compiler source, one commit)
- **Target:** `lib/ports/sock.port`, `lib/lowering/compile-front.chiral`,
  `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/crossing-wraps.chiral`,
  `lib/lowering/tal/target-linux.manifest` (row 51 only if `E386` has not
  landed), with `tools/syscall-map/syscall-map.py`,
  `docs/definitions/syscall-map.md` and `E342`'s outside file.
- **Change, `sock.port`:** after `:20`, `(porttype CSock)` with its comment.
  After `:61`, with a comment stating each arm (pending: the socket in
  `SS_CONNECTING`, no send or receive accepts it; err: the positive errno,
  nothing left open; connected: the fd word now a `Sock`; a self-connect
  answered `cf-err 99`; tags in declaration order):

  ```
  (data ConnStartR ()
    (cs-pending (1 c CSock))
    (cs-err     (errno I64)))
  (data ConnFinishR ()
    (cf-sock    (1 s Sock))
    (cf-pending (1 c CSock))
    (cf-err     (errno I64)))
  ```

  After `:75`:

  ```
  (extern sock-connect-start  (=> Bytes ConnStartR))
  (extern sock-connect-finish (=> (1 c CSock) Bytes ConnFinishR))
  (extern csock-close         (=> (1 c CSock) Unit))
  ```
- **Change, `compile-front.chiral`:** `porttype-word?` gains `"CSock"` after
  `"LSock"` (`:45`), the closing run one `)` longer; the comment's "six"
  (`:35`) becomes seven.
- **Change, `crossing-wraps.chiral`:** after `:55`,
  `(cons (pair "sock-connect-start"  "nb-sock-connect-start")`,
  `(cons (pair "sock-connect-finish" "nb-sock-connect-finish")`,
  `(cons (pair "csock-close" "nb-sys-close")`, each with an `E403` comment;
  `:70` gains three `)`.
- **Change, `sys.chiral`:** after `nb-sock-accept-t`, a header comment (E403;
  the bodies issue no `ti-sys`, the `:1115-1122` reason; each kernel-written
  cell written before its address is taken; every error arm closes what the
  body holds) and four defs, with `E386`'s `nb-sys-getsockname-t` (E386 SPEC
  `:263-266`) before them if it has not landed. The shapes, registers and
  constants are the contract; no compiler checked them, and the implementer
  checks every closing run against the reader. Each constant a mutant edits
  sits on its own line.

  ```
  ; nb-sa-in-ok(sa) -> 1 when sa is 16 bytes with sin_family 2, else 0.
  ; Pure byte op, no ti-sys, no E76 row. Shared by start and finish.
  (def nb-sa-in-ok-t TIFn
    (ti-fn "nb-sa-in-ok" 1 11
      (t-seq (ti-blen 1 0)
      (t-seq (ti-const 2 16)                               ; sizeof sockaddr_in
      (t-seq (ti-prim 3 (op-eqi) 1 2)                      ; 16 bytes ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 4 0)
            (t-seq (ti-call 5 "nb-unpack16" (cons 0 (cons 4 nil)))   ; sin_family, u16 LE
            (t-seq (ti-const 6 2)                          ; AF_INET
            (t-seq (ti-prim 7 (op-eqi) 5 6)                ; family 2 ?  (true=tag0)
              (ti-tcase 7 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-const 8 1)
                    (ti-ret 8)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 9 0)
                    (ti-ret 9)))
                nil))
                none))))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 10 0)
              (ti-ret 10)))
          nil))
          none))))))

  ; nb-sock-connect-start(sa) -> ConnStartR. cs-pending=0, cs-err=1.
  (def nb-sock-connect-start-t TIFn
    (ti-fn "nb-sock-connect-start" 1 22
      (t-seq (ti-call 17 "nb-sa-in-ok" (cons 0 nil))       ; address guard
      (t-seq (ti-const 18 0)                               ; the refused value (MA)
      (t-seq (ti-prim 19 (op-eqi) 17 18)                   ; refused ?  (true=tag0)
        (ti-tcase 19 false
          (cons (pair (pair 0 nil)                         ; nothing opened
            (t-seq (ti-const 20 22)                        ; EINVAL
            (t-seq (ti-cona 21 1 (cons 20 nil))            ; (cs-err 22)
              (ti-ret 21))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 1 2)                          ; AF_INET
            (t-seq (ti-const 2 526337)                     ; SOCK_STREAM | SOCK_NONBLOCK | SOCK_CLOEXEC (MC, MN)
            (t-seq (ti-const 3 0)                          ; protocol
            (t-seq (ti-call 4 "nb-sys-socket" (cons 1 (cons 2 (cons 3 nil))))
            (t-seq (ti-const 5 0)
            (t-seq (ti-prim 6 (op-lti) 4 5)                ; fd < 0 ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil)                   ; socket failed, nothing to close
                  (t-seq (ti-prim 7 (op-sub) 5 4)          ; errno = 0 - r
                  (t-seq (ti-cona 8 1 (cons 7 nil))        ; (cs-err errno)
                    (ti-ret 8))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-bptr 7 0)                     ; &sa
                  (t-seq (ti-const 8 16)                   ; addrlen
                  (t-seq (ti-call 9 "nb-sys-connect" (cons 4 (cons 7 (cons 8 nil))))
                  (t-seq (ti-const 10 -115)                ; -EINPROGRESS
                  (t-seq (ti-prim 11 (op-eqi) 9 10)        ; queued ?  (true=tag0)
                    (ti-tcase 11 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-cona 12 0 (cons 4 nil)) ; (cs-pending c): the fd word IS a CSock
                          (ti-ret 12)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-prim 12 (op-eqi) 9 5)   ; 0 ?  (true=tag0), finish reads it as EISCONN
                          (ti-tcase 12 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 13 0 (cons 4 nil))   ; (cs-pending c)
                                (ti-ret 13)))
                            (cons (pair (pair 1 nil)       ; any other errno: close, then cs-err
                              (t-seq (ti-call 13 "nb-sys-close" (cons 4 nil))
                              (t-seq (ti-prim 14 (op-sub) 5 9)
                              (t-seq (ti-cona 15 1 (cons 14 nil))  ; (cs-err errno)
                                (ti-ret 15)))))
                            nil))
                            none)))
                      nil))
                      none)))))))
                nil))
                none))))))))
          nil))
          none))))))

  ; nb-sock-connect-done(c, sa) -> ConnFinishR, on a connected socket: the
  ; local address through getsockname, bytes 2 to 7 against sa. Equal is a
  ; self-connect, closed and answered cf-err 99.
  (def nb-sock-connect-done-t TIFn
    (ti-fn "nb-sock-connect-done" 2 23
      (t-seq (ti-const 2 0)
      (t-seq (ti-const 3 4)
      (t-seq (ti-const 4 8)
      (t-seq (ti-const 5 12)
      (t-seq (ti-const 6 16)                               ; sizeof sockaddr_in
      (t-seq (ti-bnew 7 6)                                 ; the local address cell
      (t-seq (ti-call 8 "nb-put-u32" (cons 7 (cons 2 (cons 2 nil))))
      (t-seq (ti-call 9 "nb-put-u32" (cons 8 (cons 3 (cons 2 nil))))
      (t-seq (ti-call 10 "nb-put-u32" (cons 9 (cons 4 (cons 2 nil))))
      (t-seq (ti-call 11 "nb-put-u32" (cons 10 (cons 5 (cons 2 nil))))
      (t-seq (ti-bnew 12 3)                                ; the length cell
      (t-seq (ti-call 13 "nb-put-u32" (cons 12 (cons 2 (cons 6 nil))))   ; *lenp = 16
      (t-seq (ti-bptr 14 11)
      (t-seq (ti-bptr 15 13)
      (t-seq (ti-call 16 "nb-sys-getsockname" (cons 0 (cons 14 (cons 15 nil))))
      (t-seq (ti-prim 17 (op-lti) 16 2)                    ; r < 0 ?  (true=tag0)
        (ti-tcase 17 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-call 18 "nb-sys-close" (cons 0 nil))
            (t-seq (ti-prim 19 (op-sub) 2 16)
            (t-seq (ti-cona 20 2 (cons 19 nil))            ; (cf-err errno)
              (ti-ret 20)))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 18 2)                         ; from sin_port through sin_addr
            (t-seq (ti-call 19 "nb-beq-go" (cons 11 (cons 1 (cons 18 (cons 4 nil)))))   ; local = remote ?  (MS)
              (ti-tcase 19 false
                (cons (pair (pair 0 nil)                   ; a self-connect: close, then cf-err 99
                  (t-seq (ti-call 20 "nb-sys-close" (cons 0 nil))
                  (t-seq (ti-const 21 99)                  ; EADDRNOTAVAIL
                  (t-seq (ti-cona 22 2 (cons 21 nil))
                    (ti-ret 22)))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-cona 20 0 (cons 0 nil))       ; (cf-sock c): the fd word IS a Sock
                    (ti-ret 20)))
                nil))
                none))))
          nil))
          none)))))))))))))))))))

  ; nb-sock-connect-finish(c, sa) -> ConnFinishR. cf-sock=0, cf-pending=1, cf-err=2.
  (def nb-sock-connect-finish-t TIFn
    (ti-fn "nb-sock-connect-finish" 2 23
      (t-seq (ti-call 17 "nb-sa-in-ok" (cons 1 nil))       ; address guard
      (t-seq (ti-const 18 0)                               ; the refused value (MA)
      (t-seq (ti-prim 19 (op-eqi) 17 18)                   ; refused ?  (true=tag0)
        (ti-tcase 19 false
          (cons (pair (pair 0 nil)                         ; connect never called: close, then cf-err 22
            (t-seq (ti-call 20 "nb-sys-close" (cons 0 nil))
            (t-seq (ti-const 21 22)                        ; EINVAL
            (t-seq (ti-cona 22 2 (cons 21 nil))            ; (cf-err 22)
              (ti-ret 22)))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-bptr 2 1)                           ; &sa
            (t-seq (ti-const 3 16)                         ; addrlen
            (t-seq (ti-call 4 "nb-sys-connect" (cons 0 (cons 2 (cons 3 nil))))
            (t-seq (ti-const 5 -114)                       ; -EALREADY
            (t-seq (ti-prim 6 (op-eqi) 4 5)                ; still connecting ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-cona 7 1 (cons 0 nil))        ; (cf-pending c)
                    (ti-ret 7)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 7 0)
                  (t-seq (ti-prim 8 (op-eqi) 4 7)          ; established now ?  (true=tag0)
                    (ti-tcase 8 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-call 9 "nb-sock-connect-done" (cons 0 (cons 1 nil)))
                          (ti-ret 9)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 9 -106)           ; -EISCONN
                        (t-seq (ti-prim 10 (op-eqi) 4 9)   ; established before ?  (true=tag0)
                          (ti-tcase 10 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-call 11 "nb-sock-connect-done" (cons 0 (cons 1 nil)))
                                (ti-ret 11)))
                            (cons (pair (pair 1 nil)       ; the pending error: close, then cf-err
                              (t-seq (ti-call 11 "nb-sys-close" (cons 0 nil))
                              (t-seq (ti-prim 12 (op-sub) 7 4)
                              (t-seq (ti-cona 13 2 (cons 12 nil))  ; (cf-err errno)
                                (ti-ret 13)))))
                            nil))
                            none))))
                      nil))
                      none))))
                nil))
                none)))))))
          nil))
          none))))))
  ```

  `sys-lib` gains `nb-sa-in-ok-t`, `nb-sock-connect-start-t`,
  `nb-sock-connect-done-t`, `nb-sock-connect-finish-t` (and
  `nb-sys-getsockname-t`) after `:3178`.
- **Change, syscall map:** the three externs' entries by hand
  (`sock-connect-start` socket and connect; `sock-connect-finish` connect,
  getsockname, close; `csock-close` close), and row 51 if this step adds it.
- **Build:** `prog/compiler.prog`'s closure, so `build-new → test → promote`
  per `docs/definitions/working-discipline.md`: generations from one blob
  until two consecutive are byte-identical, a non-empty check before each
  `cmp`, a stop at `C4`. The edit adds a carrier name and library functions
  the emitter links, so the first agreement may land at `C2 == C3`. Phase 20
  (`transport.sh`, `E129`'s refused arm) and Phase 135 (`E338`) stay green.
- **Check:** M0's fixtures now build; F1, F2, F4, F5, F6 read ok by hand.
- **Size:** M, about 190 lines of compiler source.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 3 to 5 touch
> `lib/protocol/shrednet/`, outside `prog/compiler.prog`'s closure, and move no
> promoted binary; steps 1 and 6 are outside it too.

### Step 3: the hop table's relink, instant and close
- **Target:** `lib/protocol/shrednet/hop-table.chiral`,
  `lib/protocol/shrednet/sock-link.chiral`, `pool-bus.chiral` and
  `tools/test/samples/e357/` for the binders.
- **Change, `hop-table.chiral`:**
  - `(def node-link-silence-beats I64 64)`, its comment citing design
    question 8 and this SPEC's §2 row on its home. ⚑ Beside it, under link names for `E408`'s use (§15): `(def node-link-backoff-cap I64 1024)`; `node-link-wait-after` (a wait `w` and a count `j` of whole cap spans up, `(min node-link-backoff-cap (max 1 (* 2 (shr w (min j 62)))))`); `node-link-share-of` (the party `p` and a declared id `d`, `(% (+ (bget (mark-digest-bytes party-crypto-form (mark-digest-get party-crypto-form (party-mark party-crypto-form p))) 0) (* 37 (max d (- 0 d)))) 256)`, over `|d|` since a stream row's id is below 1); `node-link-put-off` (a wait and a share, `(+ w (/ (* w share) 1024))`); each typed `->`, crossing nothing. *Said until 2026-11-22: the four in `tether.chiral` as `tether-backoff-cap`, `tether-wait-after`, `tether-share-of` (over the signed id), `tether-put-off`.*
  - `LinkWire` gains `(heard I64)` after `last`, 0 at the makers (as `t0`
    is); every `link-wire` pattern and constructor in the three modules and
    `E357`'s samples binds it and passes it through.
  - `node-link-hear` takes `now` and sets `heard` to it when a frame decodes,
    whatever the audience reads (idle, unopened, hop, destination, dropped at
    the room); a `dec-parcel` refusal leaves it.
  - `hop-table-relink`, generic in `B r v k g`, ⚑ `(old (Hop r)) (new I64)` and the
    table: `joined` and `joined-gated` rewritten structurally, each route
    whose first hop has `old`'s arm and id, `hop-tether o` or `hop-peer o`, given that arm at `new` with its rest
    unchanged; a `hop-held` or `hop-bus` `old` rewrites nothing; every other field passed through. *Said until 2026-11-22: `(old I64)`, the tether arm alone (§15).* ⚑ §11 (SN-62): seventeen binders, `E357`'s ten and `E381`'s seven, the seventh `failed-links` (E381 SPEC `:171`), bound and passed through untouched: a record follows no relink, so none is re-keyed, moved or deleted.
- **Change, `sock-link.chiral`'s `hop-table-wake`:** the first wake sets
  `heard` with `t0`; a link whose read is withheld because its heard share is
  at `heard-room` has `heard` set to `now`; after the reads, each `nl-tether`
  with `now - heard` above `node-link-silence-beats` times its plan's span is
  closed by the path a hung-up link takes (its `Sock` closed, its parcels to
  `unsent-tether`, its forwards discarded and counted). `nl-stream` and
  `nl-bus` are untouched (question 8).
- **Check:** Phase 159 (`E357`) and Phase 180 (`E381`) by hand green, every
  mutant needle re-checked to occur once.
- **Size:** M, about 60 lines plus one binder per `link-wire` site (⚑ §15: about 85, the arm and the moved helpers).

### Step 4: the tether module (R1 and R2 answered, §6)
- **Target:** `lib/protocol/shrednet/tether.chiral`, new; `MAP.md`, the
  shrednet modules' line gains it.
- **Change:** a header naming the element, the design, questions 1, 6 to 12,
  15 to 19 and §2's constraints; imports `prelude/prelude`, `prelude/list`,
  `ports/sock`, `protocol/inet`, `protocol/shrednet/crypto-form`, `beat`,
  `hop-table`, `protocol/shrednet/mark` (`E385`, for the party's digest, SN-59; ⚑ for `Party` and `party-crypto-form` in `tether-open`'s type since the digest's read moved to `node-link-share-of`, §15) and `N3`'s port; no `(module …)` form, since it crosses. The
  forms (every name free at `c0f407f3`):
  - `(def tether-crypto-form CryptoForm insecure)`, `(def tether-room I64 16)`.
    ⚑ *Said until 2026-11-22: and `(def tether-backoff-cap I64 1024)`, now `node-link-backoff-cap` in `hop-table.chiral` (step 3, §15).*
  - `Tether ((t CryptoForm))`: `(tether-connect (addr Quad) (tcp (refine I64
    (>= 1) (<= 65535))) (declared (refine I64 (>= 1) (<= 65534))))`,
    `(tether-listen (addr Quad) (tcp (refine I64 (>= 1) (<= 65535))))`.
  - `TetherState ((t CryptoForm))`: `(tether-down (prev I64) (next-try I64)
    (wait I64))`, `(tether-connecting (1 c CSock) (prev I64) (deadline
    I64) (wait I64))`, `(tether-up (link I64) (since I64) (wait
    I64))`, each `wait` in beats, 0 before the first failure (⚑ *said until 2026-11-22: `failures`, a count, SN-59*), `(tether-listening (accepted (List I64)))` for a listener lent to the wake, `(tether-listening-full (1 ls LSock) (accepted (List I64)))` for one at its room (§6).
  - `TetherHeld ((t CryptoForm))`: `(tether-held (index I64) (sa Bytes)
    (declared I64) (share I64) (1 state (TetherState t)))`, `share` in 0 to 255 from ⚑ `node-link-share-of` (§15); `TetherVec ((t CryptoForm))`:
    `tether-nil`, `(tether-cons (1 hd (TetherHeld t)) (1 tl (TetherVec t)))`.
  - `TetherOpenR`: `(tether-opened (1 v (TetherVec t)) (1 lent PollLSocks) (next (Maybe I64)))`,
    `(tether-open-refused (index I64))`. `TetherStepR`, generic in the
    table's parameters: `(tether-stepped (ways (List (Way r k))) (1 v …)
    (1 lent PollLSocks) (next (Maybe I64)) (1 t …))`. `lent` is `E356`'s `PollLSocks` (E356 SPEC `:1068-1070`), each entry lent as `pl-cons` with `ready` `false`; `next` the module's next instant, handed to `hop-table-wake` as its `(Maybe I64)` (§6, §7).
  - `TetherLinkR`, on `stream-link`'s pattern (E379 SPEC row D, `:89`):
    `tether-linked (id I64) (1 t …)`, `tether-link-refused (1 s Sock) (1 t
    …)`; `tether-link-connect` and `tether-link-accept` hand a `Sock` to
    `node-link-tether` at `false` with `node-link-plan-tether`.
  - `tether-octets-ok` (each of a `Quad`'s four in 0 to 255) and
    `tether-any` (a `Quad` of four zeros); ⚑ the pacing reads `hop-table.chiral`'s `node-link-wait-after` (`j` 0 doubles and every halving comes before the doubling), `node-link-share-of` and `node-link-put-off` (step 3, §15); *said until 2026-11-22: `tether-wait-after`, `tether-share-of` (`(* 37 declared)`, the signed id) and `tether-put-off` defined here;*
    the values unchanged for a tether row, whose declared id is at least 1 (⚑ *said until 2026-11-22: `tether-delay`, `2^(failures - 1)` capped, SN-59*);
    `tether-relink-ways` (`w-tether old` to `w-tether new`, every other way
    kept).
  - `tether-open (=> (Party party-crypto-form) (List (Tether t)) TetherOpenR)`, the party the node's own, as the program hands `hop-table-publish-summary` (`docs/arcs/parts/shrednet-SN18.md:1238-1239`): rows in order, index
    from 0; a row whose octets fail, a connect row at `0.0.0.0`, or a
    declared id already seen answers `tether-open-refused` with its index,
    after `lsock-close` of every listener in `lent` so far; a connect row
    becomes `tether-down` at `prev` its declared id, `next-try` 0,
    `wait` 0, `share` ⚑ `node-link-share-of p declared`, with `pack-sa-in addr tcp`; a listen row (its `share` 0) calls `N3`'s listen
    on `pack-sa-in addr tcp` and becomes `tether-listening` with `nil`, its `LSock` onto `lent` in row order as a `pl-cons` marked `false`, a
    `lis-err` refusing by index (§2). `next` is `some 0` when a connect row exists, else `none`.
  - `tether-step (=> … I64 (List (Way r k)) (1 v (TetherVec t)) (1 lent PollLSocks) (1 t
    (HopTable …)) (TetherStepR …))`, each entry in order at `now`, the span
    `s` from the tether plan, the bound `b = node-link-silence-beats · s`, `lent` as the last wake answered it, each entry's `ready` its mark:
    - down, `now >= next-try`: `sock-connect-start`; `cs-pending c` to
      connecting with `deadline now + max(b, wait · s)`; `cs-err` to down as a failure. Down as a failure, here and below: `wait' = node-link-wait-after(wait, 0)`
      and `next-try now + node-link-put-off(wait', share) · s` (⚑ the `tether-` names until 2026-11-22, §15).
    - connecting, `now >= deadline`: `csock-close`, down as a failure. Else
      `sock-connect-finish c sa`: `cf-pending` stays; `cf-err` down as a
      failure; `cf-sock s` to `tether-link-connect`, `tether-linked id`
      relinking `prev` to `id` in the way list (`tether-relink-ways`) and the
      table (⚑ `hop-table-relink (hop-tether prev) id`, §15) and going up with `since now`,
      `tether-link-refused` closing the `Sock` and going down as a failure.
    - up: `hop-table-link link` answering `hop-table-link-none` goes down with
      `prev link`, `wait' = node-link-wait-after(wait, (now - since) / (node-link-backoff-cap · s))`,
      `next-try now + node-link-put-off(wait', share) · s` (⚑ the `tether-` names until 2026-11-22, §15; ⚑ *said until 2026-11-22: the count reset when `now - since >= b`, SN-59*).
    - listening: `accepted` pruned to the ids `hop-table-link` still answers;
      a `tether-listening` entry takes the head `pl-cons` of `lent`, its `LSock` and its `ready` mark (row order); marked and below `tether-room`, `sock-accept`, then
      `tether-link-accept`, `tether-linked id` consed onto `accepted`,
      `tether-link-refused` closing the `Sock`, `acc-err` keeping the
      listener; at the room after the accept it becomes `tether-listening-full` holding the `LSock`, else the `LSock` goes onto the next `lent` marked `false`. A `tether-listening-full` entry below the room after the prune lends its `LSock` again.
    - `next`, over the entries after the step: a down entry's `next-try`; a connecting entry's `deadline` or `now + s`, the sooner; none from up or
      listening; the least, or `none` when no entry gives one.
  - `tether-close (=> (1 v (TetherVec t)) (1 lent PollLSocks) Unit)`: `csock-close` each
    connecting socket, `lsock-close` each listener, in `lent` and in `tether-listening-full`; up links stay the
    table's, closed by `hop-table-close`.
  Every linear value threads every arm; a `Unit` result is sequenced by
  `case` (E379 SPEC row E).
- **Check:** the T-row subjects of step 6 load over the base `lib/`.
- **Size:** L, about 300 lines (SN-59's wait, share and deadline add about 10; ⚑ §15 moves about 15 of them to step 3).

### Step 5: the tether column
- **Target:** `lib/protocol/shrednet/tether-protocol.chiral`,
  `connection-protocol.chiral`.
- **Change:** as `E379`'s revisit of its tether clause settles it (question
  13): `nb-sock-connect-in` out; `sock-connect-start`,
  `sock-connect-finish`, `csock-close`, `N3`'s listen, `sock-accept` and
  `lsock-close` in; `tether.chiral` joined to both files' imports. Stop if
  that revisit has not run.
- **Check:** `E379`'s Phase 173 by hand green.
- **Size:** S.

### Step 6: the gate
- **Target:** `tools/test/samples/e403/` (the T-row subjects),
  `prog/gate-tether.chiral`, `tools/test/tether.sh`,
  `tools/test/run-tests.sh`; ⚑ `tools/test/tether-far.sh` and `tools/contain/remote.sh`'s `-x` mode for T12 (§13).
- **Change:** the subjects of §4's T rows, each importing `hop-table`,
  `sock-link`, `tether` and `protocol/inet` with no protocol form, driving
  `tether-step` and `hop-table-wake` with synthetic instants and printing its
  rows; the judge reads every fixture's lines through `gj-run-argv`
  (`lib/evidence/gate-judge.chiral:168`) and pins each mutant's red set; the
  front end on `tools/test/sock-listen.sh`'s pattern with E386's list-of-edits
  `mutant`, building each mutant's compiler or `lib/` from a scratch copy,
  each edit refused unless its needle occurs once in its def and the file
  changed; `run_phase 186 "the tether medium (E403)" tether.sh`, the patch cut
  against the index's copy.
- **Measure:** K11 on a loaded loopback, K12, K13 and K15, each through
  `contain.sh`, recorded in §2's measure-first block.
- **Size:** L, about 450 lines.

### Step 7: land
- **Change:** the re-pins of §2 (`prog/gate-region-buffer.chiral`'s `@Q@`,
  `tools/test/samples/e39/corpus.tsv`), the ledger row's rung, the roster
  row's state; the `.planning/` citations the design's audit left
  (`:429-431`) stay the design's.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no Phase 186; none of §3's names exists; every floor fixture
  refuses at load with an unknown extern on today's binary (M0).
- **Named phase:** Phase 186, `tools/test/tether.sh`, judge
  `prog/gate-tether.chiral`.
- **Rows.** F rows need no listener except F3. T rows marked `N3` wait on its
  listener; T4 and T7 run over a socketpair or no socket at all.

| row | reads | expected |
|---|---|---|
| F1 | start to a closed loopback port | `cs-pending` |
| F2 | finish on F1's socket, looped | `cf-err 111`; descriptors back to base |
| F3 (`N3`) | start and finish to a listener | `cf-sock`; a byte each way |
| F4 | start with 15 bytes; finish with family 0 on a pending socket | `cs-err 22` with nothing opened; `cf-err 22` with the socket closed |
| F5 | FD-239's self-connect loop | `cf-err 99` on the try that landed; descriptors back to base |
| F6 | start's descriptor through `F_GETFD` and `F_GETFL` | `FD_CLOEXEC` set; bit 2048 set |
| D1 | the lowest free descriptor before and after every F row | equal |
| T1 (`N3`) | two programs, one a listen row, one a connect row | a value byte-equal both ways over the tether link |
| T2 (`N3`) | the listener's program stopped and restarted | the row relinked: `hop-table-way` serves the declared `w-tether` at a new id, the joined route's first hop rewritten, the old id never issued again, every tether id at or above 65535, `next-link` unmoved |
| T3 | a connect row to a closed port under synthetic instants, opened under a party whose share for the row is 0 and again under one whose share is 128 (each key found at step 0 by ⚑ `node-link-share-of`, §15); then (`N3`), share 0, the row at wait 1024 linked and dropped after three cap spans up, linked and dropped after eleven, and linked and dropped at once | share 0: next tries at 1, 2, 4 … 1024, 1024 beats; share 128: at 1, 2, 4, 9, 18, 36, 72, 144, 288, 576, 1152, 1152; the three-span drop's next try 256 beats on; the eleven-span drop's 1 beat on; the drop at once then 2 beats on. ⚑ *Said until 2026-11-22: one beat after a drop past the 64-beat bound, no share (SN-59)* |
| T4 | an `nl-tether` over a socketpair under synthetic instants: a silent peer, a peer stopped after 700 of 1380 bytes, an idle peer, a peer flooding a node that never hears | the first two closed in the wake past 64 beats; the idle peer and the held link kept past 128 beats |
| T5 (`N3`) | seventeen strangers to a listen row | sixteen accepted links; the seventeenth accepted only after one closes; at sixteen the answered `lent` holds no handle of that listener, and after one closes it holds it again |
| T6 (`N3`) | a stream link over a socketpair beating while a connect row targets a listener whose queue is full | the stream link's missed count unchanged; the row connecting until its deadline, then down: 64 beats while its wait is at most 64, and 128 beats on the try after a 128-beat wait (SN-59) |
| T7 | `tether-open` on rows with an octet 256, a connect row at `0.0.0.0`, a declared id twice, a listen failure | each refused at its index; no descriptor left open |
| C1 | census: defs naming `sock-connect-start`, `sock-connect-finish`, `csock-close` or `N3`'s listen, over `lib/` and `prog/` outside `lib/ports/` and `lib/lowering/` | all in `tether.chiral` |
| C2 | census: `Quad`, `quad`, `pack-sa-in` over `lib/` and every `.manifest` | only `inet.chiral`, `http.chiral`, `tether.chiral` and manifests |

- **Mutants**, each run, each with a pinned red set:

| mutant | edit | breaks |
|---|---|---|
| M0 | today's binary, before step 2 | every F row (unknown extern) |
| MA | `(ti-const 18 0)` to `(ti-const 18 2)` in start and in finish | F4 |
| MS | `nb-sock-connect-done`'s `nb-beq-go` call to `(ti-con 19 1)` | F5 (`cf-sock` on a self-connect) |
| MC | `526337` to `2049` | F6 |
| MN | `526337` to `524289` | F6; T6 (the connect blocks the wake) |
| ML | the wake's silence close removed | T4 (the silent peers kept) |
| MH | the withheld read's `heard` set removed | T4 (the held link closed) |
| MT | the first wake's `heard` set removed | T4 (a fresh link closed at its first wake) |
| MM | `tether-room` compared against no bound | T5 (seventeen accepted) |
| MB | the halving in the up arm removed (`j` passed as 0) | T3 (the three-span drop's next try 1024 beats on, not 256) |
| MJ | ⚑ `node-link-put-off` answering `w`, an edit in `hop-table.chiral` (§15) | T3 (the share-128 row's tries at 8, 16 … beats, not 9, 18 …) |
| MD | the connecting deadline `now + b` | T6 (the row down 64 beats into the try after a 128-beat wait) |
| MR | `hop-table-relink` and `tether-relink-ways` calls removed in the connecting arm | T2 (the declared way answers `none`) |
| MI | `tether-link-connect` passing `true` | T2 (an id below 65535, `next-link` moved) |
| MO | `tether-octets-ok` answering true | T7 (the 256 row opens) |

- **Done when:** Phase 186 reads every row green on the promoted binary and
  every mutant red at exactly its pinned set, with K1 to K15 recorded in §2.

## 5. Residue and links

- **Deliberately unbuilt:** the AF_INET listener (`native-protocol/N3`,
  another lane's row; question 5's needs reported for it); `E129`'s three
  classes (`sys-face/SF18`, question 14); a random draw per try, which the constant share makes unneeded for dispersal (question 7; ⚑ *said until 2026-11-22: "jitter (until `E215`)"*); the seal on
  tether frames (`shrednet/SN30`); a declared peer told from a stranger
  (`shrednet/SN34`); the self-asserted mark (`shrednet/SN33`); the open
  constructor (`enforcement/N54`); the replay cache's key per accepted link
  (`E397`'s revisit, `shrednet-SN18.md` §12 residue 4); an onward step onto a
  tether (`shrednet/SN22`, which revisits question 19 if it needs one); the
  event-loop prior-art survey and the owed pins (a `research` run); the
  syscall map's regeneration (PRB-232, owner `sys-face/SF1`).
- **For the session, from this run:**
  - ⚑ *Said until 2026-11-22: a `revisit` on the design owed for R1 and R2;*
    run as SN-41 (`records/shrednet.md`), which also confirmed the
    listen-failure refusal and read the moved silence-bound def.
  - `E379`'s revisit of its tether clause (question 13) takes `csock-close`
    with the two crossings.
  - ⚑ *Said until 2026-11-22: `E357`'s revisit against `:755`, with `E356`'s `sock-fd-number`, for
    follow-ons (a) and (b) (design §9);* run as SN-43 and SN-44, and this SPEC's revisit against them
    is §7. Then a SPEC-level `pipeline-audit` of this SPEC.
- **Follow-on:** `E357`, `E381`, `E379`, `E356`, `E347`, `E386`; roster rows
  `clock/TI2`, `native-protocol/N3`, `sys-face/SF18`.
- **Related:** [[arcs/shrednet-arc]], [[banks/wire]], [[banks/port]],
  [[banks/attack-position]], [[working-discipline]],
  `docs/arcs/parts/shrednet-SN13.md`, `docs/arcs/parts/shrednet-SN18.md`.

## 6. ⚑ Revisit SN-41, 2026-11-22: R1 and R2 answered

⚑ R1 and R2 (§2 `:107-108`, the refusals at `:132-157`) held this SPEC
`blocked`. The design's revisit (`docs/arcs/parts/shrednet-SN29.md` §9,
`records/shrednet.md` SN-41) answers both, and the rows they settle are
written in place: §2 `:107-108`, step 0 `:231`, step 4 `:548-617`, T5 `:677`.
This section states what they lean on and the gate rows they add.

### What step 0 reads from `E357`

`E357`'s wake built its cell from `sock-fd-number` integers through
`poll-fds` (E357 SPEC `:214`, row I `:98`, before SN-44), so it had no floor-built cell for
this element to follow; `:755` stands against it as against the tether, and
`E379`'s row J names the same revisit. Two follow-ons, owed by a `revisit` of
`E357`'s SPEC with `E356`'s `sock-fd-number` (both taken by SN-43 and SN-44, §7):

- **(a)** the wake's pollfd cell built at the TAL floor from handles, on
  `poll2`'s precedent (`lib/ports/sock.port:80`,
  `lib/lowering/tal/sys.chiral:313-317`): its links' `Sock`s and its caller's
  `LSock`s in a linear vector, each handed back, a ready mark per caller
  handle. The vector's type, the crossing and the marks are spelled there,
  and `lent` in step 4 takes `PollLSocks`, its marks in the entries (§7).
- **(b)** `hop-table-wake` taking the caller's instant, `next` here, its
  timeout the least of its links' next beats and `next`, less `now`, 0 when
  either is past, negative when neither exists (LXSELECT:1071-1074, FD-192 at
  `records/findings.md:5833`); `hop-table-step` and `pool-bus-step` pass
  `none`.

Step 0 stopped until both landed; SN-44 landed them in text (§7). The program's loop is the wake and the
step in turn: `tether-open` answers the first `lent` and `next`, the wake
takes `next` as its `(Maybe I64)`, `ps-nil`, `lent` and the table and answers `lent` with its marks and the table, and
`tether-step` takes those and answers the next `lent` and `next`.

### Gate rows added

| row | reads | expected |
|---|---|---|
| T8 | `tether-step` under synthetic instants: a connect row down with its next try at `n`; the same row connecting with its deadline more than one span on, then less; a table holding only an up link and a listen row | `next` reads `some n`; `some (now + s)`, then `some deadline`; `none` |

| mutant | edit | breaks |
|---|---|---|
| MW | `tether-stepped`'s `next` answered `none` | T8 |
| MP | a listener at its room left on `lent` (the `tether-listening-full` arm never taken) | T5 (`lent` holds the listener at sixteen) |

Both mutants are one edit in `tether.chiral`, refused unless the needle
occurs once in its def. **Done when** reads T8, MW and MP beside §4's rows.
The wake's half of R2, its timeout from `next`, is gated by `E357`'s W6 and
M55 at its own phase (E357 SPEC `:1623`, `:1636`); T8 reads the instant this element computes.

## 7. ⚑ Revisit SN-46, 2026-11-22: `lent` is `PollLSocks`, `next` is the wake's `(Maybe I64)`

⚑ §6's follow-ons landed in text. SN-43 removed `sock-fd-number` and built
`sock-poll (=> (1 v PollSocks) (1 w PollLSocks) I64 SockPollR)` with the
pollfd cell at the TAL floor (E356 SPEC `:695`, `PollLSocks` at
`:1068-1070`: `pl-nil`, `pl-cons (1 l LSock) (ready Bool) (1 tl
PollLSocks)`). SN-44 gave `hop-table-wake` the face `… I64 (Maybe I64) (1 j
PollSocks) (1 c PollLSocks) (1 t (HopTable …)) …`, lending its links' `Sock`s
onto the front of `j`, calling `sock-poll` once with `c`, restoring the
`Sock`s last lent first, and answering `j` and `c` with their marks and the
table on its one arm (E357 SPEC `:214`, §16 `:1566-1593`). This SPEC's
hand-built `lent` and `marks` (step 4) and its references to
`sock-fd-number` (§2 `:107`, R1 `:141`, §5 `:722-724`, §6 `:741-762`) are
corrected in place; Shape C, the held state and every gate row stand.

- **`lent`.** `PollLSocks`, in `TetherOpenR`, `TetherStepR`, `tether-step`
  and `tether-close`. Each listener is lent as a `pl-cons` with `ready`
  `false`; the separate `marks` argument leaves, the mark riding in its entry
  as `poll` set it.
- **The loop.** `hop-table-step` passes `none` (E357 SPEC `:1595`), so the
  program calls `hop-table-wake` itself: its clock read as `now`, `next` as
  the `(Maybe I64)`, `ps-nil` as `j`, `lent` as `c`, and the table. The wake
  answers `j`, `c` and the table; `c` is the next `tether-step`'s `lent`. The
  `j` handed back is `ps-nil` for this caller, and its `ps-cons` arm, which
  `sock-poll` never answers here, closes each `Sock` by `sock-close`, as
  `hop-table-step` does (`:1595-1602`).
- **Two arms, kept and gated.** `sock-poll` hands back every handle in order
  on both its arms (E356 SPEC `:1059-1063`, row POLL `:832`) and the wake
  touches `c` only through it (E357 SPEC §16 `:1573-1589`), so in the
  program's loop the vector `tether-step` reads holds one `pl-cons` per lent
  listener in row order. `tether-step`'s type does not bind `lent` to the
  vector it answered, though: any other caller, T10's subject among them,
  hands it a shorter or a longer one, so both arms are reachable, and neither
  can be dropped, since `jg-nonexhaustive` refuses a missing arm
  (`docs/definitions/bug-classes.md:443`) and a left-over `pl-cons` holds a
  linear `LSock`. A `tether-listening` entry meeting `pl-nil` stays
  `tether-listening` with no accept and no lend; a `pl-cons` left after the
  last entry is closed by `lsock-close`. Every handle stays held or closed
  once. Where a later step re-lends a `tether-listening-full` entry's
  `LSock` behind such an entry, the handle-less entry takes it from the head
  and counts its accepts against its own `accepted`, never more than
  `tether-room` links per handle, so question 9's bound holds and only the
  row the ids are counted under moves. ⚑ *Said until 2026-11-22: both arms
  unreachable under the contract, for the re-audit to settle.*

### Gate rows added

| row | reads | expected |
|---|---|---|
| T9 | the program's loop over a table holding no link, one connect row down with its next try `n` beats on and its port closed, at synthetic instants (§2 `:111`): the wake at `now` 0 with `next`, then `tether-step` at `now` the wake's `next` | the wake returns within one span of `n` beats by the phase script's wall clock, and `tether-step` attempts the connect |
| T10 (`N3`) | `tether-step` over one listen row below its room, handed `pl-nil`; then over no listen row, handed one listener from `N3`'s listen | the entry stays `tether-listening`, no accept, the answered `lent` `pl-nil`; the listener closed, its port refusing a connect, the answered `lent` `pl-nil` |

| mutant | edit | breaks |
|---|---|---|
| MQ | the loop hands `none` to `hop-table-wake` in place of `next` | T9 (the wake waits without bound) |
| MU | the left-over `pl-cons` put onto the answered `lent` in place of `lsock-close` | T10 (the answered `lent` holds the listener) |

MQ is one edit in the T9 subject's loop, MU one in `tether.chiral`, each
refused unless the needle occurs once. T9's and T10's pins are derived and
unmeasured; no build ran. **Done when** reads T9, T10, MQ and MU beside §4's
and §6's rows. ⚑ *Said until 2026-11-22: T9 under the monotonic clock,
against §2 `:111`; no T10 or MU.* ⚑ *Said until 2026-11-22 (§12): MN and ML, the names of §4's `526337` mutant and silence-close mutant (`:691-692`); SN-46's row says MN.*

Prior art: SN-43's nix `PollFd` built from a borrowed handle (NIXPOLL:18-21,
:38-48, FD-192 at `records/findings.md:5829`); the least-timer survey stays
owed (§5). Status `draft` for a SPEC-level `pipeline-audit` of §2's two rows,
step 4, §6 and this section; step 0 then confirms `E356` and `E357` built.

## 8. SPEC re-audit, 2026-11-22, after SN-41 and SN-46

**AUDITED**, no FLAG. Text-level: no build, no probe. Four FIXes.

- **Citation truth.** §6 and §7 were read against the design's §9 and §10
  (re-audited the same day, its §11) and `E357`'s §16. `PollLSocks` at E356
  SPEC `:1068-1070`, the face, `:1595` and `:1595-1602` hold. FIX: §16's face
  opens at `:1566`, not `:1565`.
- **Code-forces honesty.** Step 4 matches the design: listeners lent as
  `pl-cons` marked `false` in row order, a `tether-listening-full` entry at
  its room kept out, `next` the least of down entries' `next-try` and
  connecting entries' `deadline` or `now + s`, none from up or listening.
- **Gate soundness.** FIX: T9 read the monotonic clock, which §2 `:111`
  refuses to every subject while `records/author-calls.md:754` stands
  unreviewed; T9 now runs at synthetic instants with the wake's return timed
  by the phase script. FIX: §6 left the wake's half of R2 to `E357`'s
  follow-on; it is W6 and M55 (E357 SPEC `:1623`, `:1636`). FIX, the two
  flagged arms: they are reachable, since `tether-step`'s type does not bind
  `lent` to the vector it answered, and neither can be dropped
  (`jg-nonexhaustive`, `docs/definitions/bug-classes.md:443`; a left-over
  `pl-cons` holds a linear `LSock`). Kept, with each handle held or closed
  once and question 9's bound per handle shown, and gated by T10 and MU.
  T8, MW, MP and MQ each name a red row. ⚑ *MU and MQ were ML and MN until §12.*
- **Plan sizing.** Unchanged; step 4 stays L.
- **Residue.** Every `E#` named is minted.

Next step: step 0, once `E356` and `E357` are built.

## 9. ⚑ Revisit SN-59, 2026-11-22: the wait, the share and the deadline

The design's revisit against FD-248 (`docs/arcs/parts/shrednet-SN29.md` §12,
questions 7 and 8 at `:299-300`, re-audited in its §13) changes three
things this SPEC carried, each corrected in place and marked:

- **The wait.** A row holds its wait in beats where it held a failure
  count. A failure doubles it to the cap; a drop after the link was up
  halves it once per whole cap span up before the doubling
  (`tether-wait-after`), where the count reset after 64 beats up. No pattern
  of holds and drops then draws more than one connect per 1025 beats; the
  reset let one draw a connect per about 20. §2 `:103`, `:105`; step 4's
  state, helpers and down, connecting and up arms; T3; MB.
- **The share.** Each connect row holds a share, 0 to 255, from byte 0 of the
  node's own party digest and its declared id (`tether-share-of`), and every
  try is put off by `share / 1024` of its wait (`tether-put-off`), so rows
  and nodes dropped together by one hub disperse with no entropy drawn.
  `tether-open` takes the node's `(Party party-crypto-form)` and the module
  imports `E385`'s `mark.chiral`, so this element builds after `E385`. §1,
  §2 `:105`, step 4, T3, MJ, §5.
- **The deadline.** A connect's deadline is `now + max(b, wait · s)`, the
  bound until the wait passes it, then the wait, up to 65,536 ms at `k` 6.
  §1, step 4's down arm, T6, MD.

Step 0 also confirms `E385` built and reads the landed spellings of
`party-mark`, `mark-digest-get`, `mark-digest-bytes` and `bget`. T6's
extension runs about 900 beats, a minute at `k` 6, while the stream link
beats.

## 10. SPEC re-audit, 2026-11-22, after SN-59

**AUDITED**, no FLAG. Text-level: no build, no probe. No FIX; line counts
through `:617` held, so `:564-617` still spans step 4's forms.

- **Citation truth.** `docs/arcs/parts/shrednet-SN18.md:1238-1239` hands the
  node's own `(Party k)` to the publish; E385 SPEC `:177` (FNV-1a-64 little
  endian, so byte 0 is the low byte), `:201` (`Party`), `:228-232` (the
  three readers) hold; FD-248 is `records/findings.md:6932`.
- **Code-forces honesty.** Step 4 carries the design's questions 7 and 8 as
  written: the halving keyed to `tether-backoff-cap` and before the doubling,
  `j` capped at 62 so no shift reaches the word, the share only lengthening a
  wait, a listen row's share 0, the deadline's floor the bound. The design's
  computed bound (one connect per 1025 beats) is the design's, not re-derived
  here.
- **Gate soundness.** Each new mutant names a red row whose expectation
  differs under it: MB (T3's three-span drop at 1024, not 256), MJ (T3's
  share-128 tries at 8, 16, not 9, 18), MD (T6's try after a 128-beat wait
  down at 64). T3's eleven-span and at-once drops agree with
  `tether-wait-after`: from wait 256, `shr` by 11 is 0, so 1 beat; from 1, 2.
- **Plan sizing.** Step 4 stays L, about 300 lines.
- **Residue.** Every `E#` named is minted (`E385`, `E403`). The catalog's
  minted row still names "the backoff reset" among the mutants and nothing of
  the share or the deadline; the design's §13 reports it, and neither run
  writes the catalog.

Next step: step 0, once `E356`, `E357` and `E385` are built.

## 11. ⚑ Revisit SN-62, 2026-11-22: the record of a failed give, which the relink rewrites nowhere

**AMEND.** Trigger: `SN18`'s revisit SN-62 (`records/shrednet.md` SN-62),
design §19 item 3 (`docs/arcs/parts/shrednet-SN18.md:1602-1645`) and
residue 2 (`:1776-1778`), carried by `E381`'s SPEC §15 (residue 1 at
E381 SPEC `:1280-1283`). `HopTable` gains a seventh `E381` field,
`(failed-links (Map I64 (HopFailed v)))`, unrestricted, after `own-summary`
and before `(1 buses B)` (E381 SPEC `:167-171`, `HopFailed` at `:191`,
`hop-fail-room` 256 at `:193`), written by `hop-table-fail` (`:1172-1196`)
and read by `hop-route-failed` in all three routers (`:1153-1171`). A record
ends with its link and follows no relink (design §19 item 3, (b) taken). The
shape C, M2, T2, L1, steps 0 to 7, rows F1 to T10 and every mutant stand.
Written in place, lines held at 933: §1 `:40`, §2 `:97`, step 0 `:230`,
step 3 `:536`.

- **The binder.** `hop-table-relink` cases the table, so it binds every
  field: `E357`'s ten (E357 SPEC `:191`) and `E381`'s seven, `held`,
  `peers-heard`, `joined`, `joined-gated`, `summaries`, `own-summary`,
  `failed-links`. It rewrites `joined` and `joined-gated` and hands
  `failed-links` back as bound; a dropped binder is a load refusal (E357
  SPEC Q4b, `:84`). Step 0 reads the landed field list and its order; step 3's
  size moves by one binder at one site.
- **Why nothing is rewritten.** The relink's `old` is never a live link when
  it runs: the first is the row's declared id, which no live tether takes
  (question 6, every tether id local), and each later one is the id the up
  arm found gone (`hop-table-link-none`, step 4). A fail reported over a
  route answered before the relink therefore meets an absent link or another
  arm and records nothing (`hop-table-fail` arm 2, E381 SPEC `:1176-1179`).
  The record standing at the dead id serves nothing, since no id is issued
  twice (`SN18` decision 11), counts against no room, since `hop-table-fail`
  drops closed links' records before it counts (arms 3 and 6), and goes at
  the next fail. The relinked route takes the new id unrecorded. Re-keying
  would carry one forged part into a denial of a declared route for the
  table's life (design §19 item 3 (a)).
- **The boundary.** `tether.chiral` never cases the table (§2 `:96`, E357
  C3), so no def of this element but `hop-table-relink` can reach
  `failed-links`, and that one passes it through. The rule is held by the
  module boundary and gated by T11.

### Gate rows added

| row | reads | expected |
|---|---|---|
| T11 | a table with no listener: tethers `a` and `b` made by `node-link-tether` at `false` over two socketpairs (as T4's); party Q by `party-of`, joined by `hop-table-read` on `(route-of (hop-tether 7) nil)`, 7 a declared id; marks A and B by `mark-of`. `hop-table-relink (hop-tether 7) a` (⚑ `7` until 2026-11-22, §15); `hop-table-route` over `[w-peer Q]` for A; `hop-table-fail` of A over `(route-of (hop-tether a) nil)`; `[w-peer Q]` for B; `hop-table-relink (hop-tether a) b`; then `[w-peer Q]` for A and for B, `[w-tether b]` for B, `[w-tether a]` for B | `(route-of (hop-tether a) nil)`; `hop-table-fail-recorded` (a one-step tether route, link-wide); `none`; after the second relink `(route-of (hop-tether b) nil)` twice, `(route-of (hop-tether b) nil)`, and `none` (the record standing at `a`) |

| mutant | edit | breaks |
|---|---|---|
| MF | `hop-table-relink` re-keys the `failed-links` entry at `old`'s id to `new` (the record follows) | T11 (Q's route and `[w-tether b]` answer `none`; `[w-tether a]` serves) |
| MG | `hop-table-relink` answers the table with `failed-links` `mtip` | T11 (`[w-tether a]` for B serves the tether `a`) |

Each pin was traced through every row: no other F or T row records a
failure, so MF and MG turn T11 alone; MR, MI and the wake's mutants (ML, MH,
MT) reach no T11 reading, since T11 calls `hop-table-relink` itself, makes
its tethers by `node-link-tether` and runs no wake. MF and MG are each one
edit in `hop-table.chiral`, refused unless the needle occurs once in its def.
T11 needs no `N3`, no instant and no wake; its subject is about 40 lines in
`tools/test/samples/e403/` and the judge's rows about 10 (step 6 to about 500
lines). Pins derived and unmeasured; no build ran. **Done when** reads T11,
MF and MG beside §4's, §6's and §7's rows.

- **Prior art.** Design §19's: libtorrent bans a failing peer's address and
  keeps the ban across restarts (FD-249's pin, LTTORRENT:4863-4864,
  :7352-7354, :2216-2219), the departure (b) names, since the `insecure`
  form binds no party to a tether and `SN33` may let a record follow a
  key-bound party. This stage's fork, a binder passed through, is the tree's
  own (§2 `:97`). No query added.

Next: `pipeline-audit` at SPEC level on this section.

## 12. SPEC re-audit, 2026-11-22, after SN-62

**AUDITED**, no FLAG; status `:6` stays `audited`. Text-level: no build, no
probe, no `contain.sh`. Two FIXes, each in place, so lines 1 to 933 keep
their count.

- **Citation truth.** §11 read against its sources: `SN18` design §19 item 3
  `:1602-1645` and residue 2 `:1776-1778`; E381 SPEC `:167-171` (the fields,
  `failed-links` last), `:191` (`HopFailed`), `:193` (`hop-fail-room`),
  `:1153-1171` (`hop-route-failed` and the three routers), `:1172-1196`
  (`hop-table-fail`, arm 2 at `:1176-1179`, the drop before the count at arms
  3 and 6); E357 SPEC `:84` (Q4b), `:191` (ten fields); FD-249 at
  `records/findings.md:6945`; LTTORRENT:2216-2219, :4863-4864, :7352-7354
  each read in the pin. FIX: E381's residue 1 cited `:1281-1284`; it spans
  `:1280-1283`.
- **Code-forces honesty.** §11 opens every target it agrees with: the
  table's field list and order in E381 step 1, the binder rule in E357's Q4b,
  `hop-table-fail`'s arms, and the C3 boundary (§2 `:96`) that keeps
  `tether.chiral` off the table. It re-decides nothing: design §19 item 3
  took (b), and §11 carries it as a pass-through. T11's join on
  `(route-of (hop-tether 7) nil)` passes `hop-table-read`, whose refusals are
  a held hop, a bus hop not last and a long route (E381 row J), none of them
  a one-step tether route at a declared id.
- **Plan sizing.** Step 3 gains one binder at one def and stays M, one
  commit. Step 6 gains a subject and stays L, about 500 lines, one commit.
  Both under the serial lib-build rule (§3).
- **Gate soundness.** T11 has two mutants, MF (the record follows) and MG
  (the record dropped), each turning a different T11 reading, and no other
  row reads a record, so their red set is T11 alone; tracing §4's, §6's and
  §7's mutants through T11 turns none. FIX: §7 named its mutants MN and ML,
  the names §4 gives the `526337` and silence-close mutants (`:691-692`), so
  "every mutant red at exactly its pinned set" named two edits each. §7's
  are MQ and MU, in its table, its prose and §8 (`:836-843`, `:871-872`),
  marked `⚑`. `records/shrednet.md`'s SN-46 row keeps its MN, the record
  of what was written then.
- **Residue.** Every `E#` named is minted (`E357`, `E381`, `E385`, `E403`);
  `SN33` is a roster row (`docs/arcs/shrednet-arc.md:201`).
- **Prior art.** §11's stands: FD-249's libtorrent ban and its persistence,
  departed from by design §19 item 3. No query added.

Next step: step 0, once `E356`, `E357`, `E381` and `E385` are built.

## 13. ⚑ Revisit SN-70, 2026-11-22: T12, the two-device step

**AMEND.** Trigger: `records/author-calls.md:818`, ruled (b): *"a recurring
step of `SN29`'s phase that starts the far end on shredtower over SSH and
exchanges a value with it from this machine, deferring when shredtower does
not answer."* The design carries it as question 20 and its §14
(`docs/arcs/parts/shrednet-SN29.md`, re-audited in its §15). Shape C, M2, T2,
L1, steps 0 to 5 and every row and mutant above stand; step 6 gains a script
and a `remote.sh` mode (its target line, `:633`, marked ⚑), and the gate gains
T12 and T12g. Lines 1 to 1044 hold their count.

### T1's pair, the bytes T12 ships

T12 runs T1's two subjects unchanged, so each reads its address from its run
directory rather than holding `127.0.0.1`:

- each reads `./row`, one line `a.b.c.d P`, and builds its `Tether` row from
  it: the listen subject a `tether-listen` at that quad and port, the connect
  subject a `tether-connect` to them with declared id 1. T1's front end
  writes `127.0.0.1 P` for both; T12 writes the far quad.
- the listen subject prints `T1 listening` once `tether-open` answers
  `tether-opened`, or `T1 listen-refused <index>`; T1's FIFO sequencing (§2
  `:116`) waits on that line too.
- each prints `T1 sent <hex>` and `T1 got <hex>`, the connect subject sending
  T1's value V1 and the listen subject answering V2, and exits once its
  exchange is done.

The tree's binaries carry one `PT_LOAD` and no `PT_INTERP` (`bin/chirality-bin`,
read 2026-11-22), so a subject built here runs on an x86_64 Linux host with no
loader; shredtower is x86_64 (`tools/contain/remote.sh:8`). K17 reads it there.

### The step, `tools/test/tether-far.sh`

One function, `t12_two_device`, sourced by `tether.sh` and called after T1 on
the base tree, never in a mutant run (design §14). The setting is
`CHIRALITY_TETHER_FAR`, `user@a.b.c.d`. In order, stopping at the first that
holds:

| # | reads | answers |
|---|---|---|
| 1 | the setting unset or empty | `DEFER T12 unset: CHIRALITY_TETHER_FAR names no far host` |
| 2 | the setting not `[^@ ]+@` and four dot-separated octets, each 0 to 255 | `FAIL T12 setting: <value>` |
| 3 | the quad `0.0.0.0`, in `127.0.0.0/8`, or a `/32 host LOCAL` entry of `/proc/net/fib_trie` | `DEFER T12 same machine: <quad> is an address of this host` |
| 4 | `ssh -o BatchMode=yes -o ConnectTimeout=15 "$CHIRALITY_TETHER_FAR" 'cat /etc/machine-id 2>/dev/null; echo .'` failing | `DEFER T12 silent: <setting> did not answer over SSH (exit <n>: <last stderr line>)` |
| 5 | the far `machine-id` non-empty and equal to this host's `/etc/machine-id` | `DEFER T12 same machine: machine-id <id>` |

Checks 1 to 3 issue no `ssh`. Past check 5:

1. `P` is `20000 + RANDOM % 10000`; a port the far host already holds reads
   `T1 listen-refused` and draws another (step 3). `row` holds `<quad> P`.
2. `CHIRALITY_REMOTE_HOST` (`remote.sh:52`) set to the setting,
   `CHIRALITY_REMOTE_HOST="$CHIRALITY_TETHER_FAR" tools/contain/remote.sh -x
   <listen subject> -x row -n tether-far-$$ -m 512 -t 60 -- ./<listen subject>`
   starts in the background, its stdout into a FIFO, its stderr into a file.
3. The FIFO is read for up to 30 s. `T1 listening` goes on. `T1
   listen-refused` draws a new `P` and a new run, up to five, then `FAIL T12
   listen`. `remote.sh` ending first: a `remote.sh: cannot reach` line
   (`remote.sh:76`) is `DEFER T12 silent`; any other end is `FAIL T12 far not
   contained (remote.sh exit <n>: <stderr line>)`. No bare run is tried.
4. The connect subject runs here with `row` the same, under `timeout 60`.
5. `ok T12 two devices: <quad>` when the near printed `T1 got V2`, the far
   printed `T1 got V1` on the FIFO, and the far's `contain.sh` line, which
   it writes to stderr (`tools/contain/contain.sh:153`), reads `rc=0` in the
   stderr file; else `FAIL T12` naming the reading missing.
6. The step waits on `remote.sh` under `timeout 90`. The far run has ended by
   then at its exit or its 60 s deadline, `contain.sh` killing and removing
   its group (`tools/contain/contain.sh:17-22`, `:131`), and `-x` removes its
   directory. Past 90 s the step kills its own `ssh`, which leaves the far
   run to its deadline, and reads `FAIL T12 far run outlived its wait`.

`tether.sh` counts `deferred` beside `passed` and `failed`, as
`tools/test/transport.sh:203-204` does, and exits 0 when nothing failed.

### `remote.sh -x FILE`

`getopts` gains `x:` (`remote.sh:54`); `-x` repeats, and with `-c`, `-w` or
`-o` it is refused with exit 2. With `-x`: no push, no clone, the bare
repository untouched; `~/chirality-builds/NAME` removed and made fresh; each
FILE sent by `ssh … 'cat > chirality-builds/NAME/<basename>'` and made
executable when the local file is; `contain.sh` shipped as today (`:80-81`);
COMMAND run from that directory under the same entry (`:93-100`), with the
remote shell running the entry without `exec` so that it removes the
directory after COMMAND ends, whatever its exit, and exits with COMMAND's
code. About 25 lines, the header gaining a paragraph. Every other mode is
unchanged.

### Gate rows added

| row | reads | expected |
|---|---|---|
| T12 (`N3`) | `t12_two_device` under the session's `CHIRALITY_TETHER_FAR` | `ok T12 two devices` when the setting names another host that answers; `DEFER T12 unset`, `same machine` or `silent` otherwise, never `ok`; any `FAIL` red |
| T12g | `t12_two_device` five times with a shim directory leading `PATH` whose `ssh` prints `T12g ssh-called` and exits 255: the setting unset; `u@127.0.0.1`; `u@shredtower`; `u@192.0.2.1` (TEST-NET-1); `u@` and the first non-loopback `/32 host LOCAL` address of `/proc/net/fib_trie` | `DEFER T12 unset`; `DEFER T12 same machine`; `FAIL T12 setting`; `DEFER T12 silent`; `DEFER T12 same machine`; `T12g ssh-called` printed once, by the fourth. A host with no such address prints `T12g no-local-address` for the fifth |

| mutant | edit | breaks |
|---|---|---|
| MX | check 3's `/proc/net/fib_trie` read removed, `127.0.0.0/8` and `0.0.0.0` kept | T12g (the fifth reads `DEFER T12 silent`, `ssh-called` twice) |
| MZ | check 4's failing arm answering `ok T12` | T12g (the fourth reads `ok`) |
| MV | check 2 removed | T12g (the third reads `DEFER T12 silent`, `ssh-called` twice) |

T12g needs no network, no `N3` and no far host, and runs in the base run and
in the three mutant runs above, which edit a scratch copy of
`tether-far.sh`, one needle each, refused unless it occurs once in the file.
No other mutant reaches T12g, which loads no `lib/` code. T12 runs only in the
base run.

### Probes added

| probe | reads | expected | feeds |
|---|---|---|---|
| K16 | a listener on shredtower at its tailnet quad and a port in 20000 to 29999, connected from the VM and from the laptop | the connect completes; no host firewall drops the range | T12: a dropped port reads `FAIL T12` on every run with the setting named |
| K17 | a subject built on the VM, shipped by `-x`, run on shredtower | it runs and prints its rows | T12 |

Both run by hand before T12 is wired into `tether.sh`, recorded in §2's
measure-first block.

**Done when** reads T12g, MX, MZ and MV beside §4's, §6's, §7's and §11's
rows, and T12 at `ok` on one run whose near host is not the far host,
recorded with both hosts named; a deferred T12 is reported as deferred and
never counted toward it. Size: step 6 gains about 95 lines (`tether-far.sh`
about 70, `remote.sh` about 25) and stays L.

Prior art: Phase 20 (`tools/test/transport.sh:176-199`), followed for the
setting, the check before the run and the deferral's count. The two-host
survey (Go's `testenv`, kselftest's `net/` scripts) is owed research, the
queries named in design §14; nothing here leans on it.

## 14. SPEC re-audit, 2026-11-22, after SN-70

**AUDITED**, no FLAG; status `:6` stays `audited`. Text-level: no build, no
probe, no `ssh`, no `contain.sh`. Four FIXes, each in §13; lines 1 to 1044
keep their count, `:633` edited in place.

- **Citation truth.** Read in place: `records/author-calls.md:818`;
  `tools/contain/remote.sh:8` (x86_64), `:52` (`CHIRALITY_REMOTE_HOST`),
  `:54` (`getopts "m:t:n:c:wo:"`), `:76` (the `cannot reach` refusal),
  `:80-81` (`contain.sh` shipped), `:93-100` (the entry);
  `tools/contain/contain.sh:17-22`, `:131`, `:148`, `:153`;
  `tools/test/transport.sh:176-199`; §2 `:116`; design §14 and §15.
  `bin/chirality-bin`'s program headers were read: `ET_EXEC`, one
  `PT_LOAD`, no `PT_INTERP`. FIX: the far's exit was read from the FIFO, but
  `contain.sh` writes its `rc=` line to stderr (`:153`); step 5 reads it in
  the stderr file. FIX: the tally cited `transport.sh:199-203`; the count and
  the exit test are `:203-204`. FIX: step 1 placed `P` under the kernel's
  default ephemeral range, an outside fact pinned nowhere; it now rests on
  the retry alone. FIX: step 2 named `CHIRALITY_REMOTE_HOST` without its
  line, `:52`.
- **Code-forces honesty.** §13 opens what it rests on: `remote.sh` has no
  file-shipping mode (`:54`), so `-x` is specified as a change with its
  refusals (`-c`, `-w`, `-o`) and its cleanup; T1's subjects had no address
  contract in §3, so §13 states one that T1 and T12 share; `contain.sh`
  makes no network namespace (`:148`), so the far listener binds the host's
  quad.
- **Plan sizing.** Step 6 gains about 95 lines over two files and stays L,
  one commit; `remote.sh` is outside `lib/`, so the serial lib-build rule
  (§3) does not reach it.
- **Gate soundness.** T12 can answer `ok` only past checks 1 to 5, and only
  on both ends' readings and the far's `rc=0`; a stranger at the far
  listener can turn it red and not green (design §14). T12g's five readings
  each differ under one mutant: MX the fifth, MZ the fourth, MV the third,
  each traced through the five calls with the shim; the base prints
  `ssh-called` once, so a guard that reached `ssh` early reads red too. No
  `lib/` mutant reaches T12g, which loads no `lib/` code, and T12 runs in no
  mutant run, so every earlier red set stands. Done-when counts T12 only at
  `ok` with both hosts named.
- **Residue.** Every `E#` named is minted (`E403`). K16 and K17 are owed by
  hand before T12 is wired. The two-host prior-art survey is owed (design
  §14). The catalog's minted row names the loopback pair alone, and
  `docs/arcs/parts/shrednet-SN5.md:197` still reads that no suite phase
  starts a program on a second device; neither is written by this run.

Next step: step 0, once `E356`, `E357`, `E381` and `E385` are built; K16
and K17 before T12 is wired.

## 15. ⚑ Revisit SN-74, 2026-11-22: the relink keyed by arm, the pacing in `hop-table.chiral`

**AMEND.** Trigger: `E408` minted from `docs/arcs/parts/shrednet-SN50.md`
(SN-61, SN-63, SN-72; commit `9469e0a5`). SN50 names two things this SPEC
owes, each a revisit of a SPEC nothing has built (SN50 residue 1,
`:367-370`; §5 `:268-269`):

- **The relink's arm**, question 5 (`:279`): *"keyed by arm and id:
  `hop-peer old` to `hop-peer new` for a stream, `hop-tether old` to
  `hop-tether new` for a tether, every other hop and field passed
  through"*. A stream row's declared id is below 1 (question 4, `:278`), a
  tether's 1 to 65534 (step 4's `Tether`), and a live dialed stream's slot id
  1 to 65534, so a tether's declared id may equal a live stream's. Matching
  the id alone, a tether's relink would rewrite a joined `hop-peer` route on
  that stream (`:279`).
- **The pacing helpers' home**, design §3 item 5 (`:111-114`) and question 7
  (`:281`): *"The helpers and `tether-backoff-cap` move to `hop-table.chiral`
  under link names, the reason question 12 moved the bound there (E403 SPEC
  `:103`)"*. `tether.chiral` names the tether crossings, and `port-gate`
  judges every global a composite loads (E379 SPEC row C, `:88`), so
  `E408`'s `stream-dial.chiral` cannot import it under `stream-protocol`.
  Question 7 also takes the share over `|declared|`, since a stream row's id
  is below 1.

Shape C, M2, T2, L1 and steps 0 to 7 stand. Written in place, lines 1 to
1217 holding their count: §2 `:103`, `:126`, `:128`; step 3 `:526`,
`:533-536`, `:546`; step 4 `:554`, `:556-557`, `:566`, `:577-578`, `:586`,
`:593-594`, `:599`, `:602-603`, `:617`; T3 `:675`; MJ `:697`; T11 `:978`;
MF `:982`.

- **The names.** SN50 says "link names" and spells none. This SPEC takes the
  prefix `hop-table.chiral` already gives its link part,
  `node-link-silence-beats` (step 3) and the makers (E357 SPEC row H,
  `:97`): `node-link-backoff-cap`, `node-link-wait-after`,
  `node-link-share-of`, `node-link-put-off`. None has a site in any
  `.chiral`, `.prog`, `.port`, `.sh`, `.manifest`, `.profile` or `.md` file
  (`grep -rlw`, 2026-11-22), and no component is `port`, `host`, `seal` or
  `emit` (§2 `:113`). The room stays `tether-room` in `tether.chiral`; a
  stream row has no listener.
- **The share over `|d|`.** `(max d (- 0 d))` from `prelude.chiral`'s `max`
  (`:179`) and `-` (`:60`), no new def. A tether row's id is at least 1, so
  every share this element computes is unchanged and T3's pins stand.
- **The remainder's spelling.** The prelude's remainder is `%`
  (`lib/prelude/prelude.chiral:63`); no `mod` is defined under `lib/`. The
  moved `node-link-share-of` spells `%`. The superseded text at `:578`
  spelled `mod`, the record of what was written then.
- **The module's fence.** The four defs read `bget` (`prelude.chiral:97`),
  `shr` (`:71`), `min`, `max` (`:179-183`) and `E385`'s three digest readers.
  `hop-table.chiral` already imports `protocol/shrednet/mark` (E357 SPEC
  `:759`), so it gains no import, crosses nothing, and stays under its
  `(cat A)` form (E357 SPEC row C, `:92`; S1 and F1). `tether.chiral` keeps
  its `mark` import for `tether-open`'s `(Party party-crypto-form)`.
- **The relink's head.** `old` is a `(Hop r)`, `E381`'s sum (E381 SPEC
  `:165`), so the arm and the id travel as one value and no new data is
  added under `E341`'s census. A `hop-held` or `hop-bus` `old` rewrites
  nothing: a bus link is never relinked. The tether calls
  `hop-table-relink (hop-tether prev) id`; `E408`'s dial calls it with
  `(hop-peer prev)`. `tether-relink-ways` is unchanged: a `w-peer` way names
  a party, so the stream needs no way rewrite (SN50 §3 item 3, `:104-106`).
- **Censuses.** None of this element's censuses counts the moved defs. C1
  counts defs naming a tether crossing, and the four name none, so C1 still
  reads `tether.chiral` alone. C2 counts `Quad` and `pack-sa-in`, which they
  do not name. `E357`'s C2 (E357 SPEC `:395-398`) still reads no crossing in
  `hop-table.chiral`.

### What `E381`'s SPEC must hold

`hop-table.chiral` is `E357`'s module (E357 SPEC step 1, `:170`), and `E381`
adds `Hop`, `Way` and the table's fields to it (E381 SPEC `:26`, row B
`:65`). Against this revisit, `E381`'s SPEC must hold three things, and it
holds each as written, so it owes no edit:

1. `Hop`'s `hop-peer` and `hop-tether` stay two arms, each `(link I64)`
   (`:165`), since the relink keys on the arm.
2. G11's census that no def is typed `=>` (`:354-356`) passes over
   `hop-table.chiral` with this element's defs in it. The four moved defs, the
   relink and `node-link-silence-beats` are each `->` or a constant.
3. `hop-table-relink` is one more `hop-table` case site that binds the seven
   fields when `E381` lands them (row B, `:65`; §11 here).

### Gate rows added

| row | reads | expected |
|---|---|---|
| T13 | a table with no listener: stream link `1` made by `node-link-stream` at `true` and tether `a` by `node-link-tether` at `false`, each over a socketpair (as T4's); party Q joined by `hop-table-read` on `(route-of (hop-peer 1) nil)` and party R on `(route-of (hop-tether 1) nil)`, 1 a tether's declared id equal to the live stream's; mark A by `mark-of`. `hop-table-relink (hop-tether 1) a`; then `hop-table-route` over `[w-peer R]` and over `[w-peer Q]` for A | `(route-of (hop-tether a) nil)`; `(route-of (hop-peer 1) nil)` |

| mutant | edit | breaks |
|---|---|---|
| MK | `hop-table-relink`'s arm test removed, so a first hop of either arm whose id is `old`'s takes `new` on its own arm | T13 (`[w-peer Q]` answers `none`, since `hop-peer a` meets the tether arm) |

The pin was traced through every row. T2 and T11 hold no stream route, so
MK turns T13 alone. MR, MI, MF, MG and the wake's mutants reach no T13
reading, since T13 calls the relink itself, records no failure and runs no
wake. MK is one edit in `hop-table.chiral`, refused unless its needle
occurs once in its def. T13's join on an absent tether at `1` passes
`hop-table-read`, which checks no first link's presence (SN50 `:278`; E381
row J, `:73`). Its subject is about 35 lines and the judge's rows about 5. The
pins are derived and unmeasured, and no build ran. **Done when** reads T13
and MK beside §4's, §6's, §7's, §11's and §13's rows.

`E408`'s gate owns the halves this element cannot reach: a `hop-peer` relink
leaving a tether route, and a share at a negative declared id against a
mutant dropping the `|d|` (its catalog row: "the relink matching an id on any
arm", "the halving and the share each removed").

- **Prior art.** SN50's. The pacing is FD-248's (`records/findings.md:6932`),
  unchanged here. The relink keyed by arm is the tree's own: a hop's arm
  names the link kind the router checks it against (E381 SPEC row C, `:66`).
  No query added.
- **Residue.** `SN29` question 12's line, which places the cap in
  `tether.chiral` (SN50 residue 1, `:369-370`), is the design's to carry and is
  not written here. The catalog's minted `E403` row is not written.

## 16. SPEC re-audit, 2026-11-22, after SN-74

**AUDITED**, no FLAG; status `:6` stays `audited`. Text-level: no build, no
probe, no `pack.py`, no `contain.sh`. Two FIXes, each in §15; lines 1 to
1217 keep their count.

- **Citation truth.** Read in place: SN50 `:104-106`, `:111-114`,
  `:268-269`, `:278`, `:279`, `:281`, `:367-370`; E357 SPEC `:92` (row C),
  `:97` (row H), `:170`, `:395-398` (C2), `:759`; E381 SPEC `:26`, `:65`,
  `:66`, `:165`, `:354-356`; E379 SPEC `:88`; `lib/prelude/prelude.chiral:60`,
  `:63`, `:71`, `:97`, `:179-183`; E381 SPEC `:73` (row J). FIX: the moved share was written with
  `mod`, which no module under `lib/` defines; the prelude's remainder is `%`
  (`:63`), and step 3 spells it so. FIX: three spans read short: SN50's
  residue 1 runs to `:370`, the prelude's `min` ends at `:183`, and row J
  is E381 SPEC `:73`.
- **Code-forces honesty.** §15 opens every target it leans on: the module's
  imports and fence (E357), `Hop`'s arms and G11 (E381), the prelude's
  operators. It re-decides nothing SN50 settled. The arm key and the move are
  SN50's questions 5 and 7. The names and the `(Hop r)` head are the SPEC's
  spellings, which SN50 left open.
- **Plan sizing.** Step 3 grows to about 85 lines in one module and stays M,
  one commit. Step 4 shrinks by about 15 and stays L. Both fall under the
  serial lib-build rule (§3).
- **Gate soundness.** MK turns T13's second reading, and no other row holds a
  stream route. MJ now edits `hop-table.chiral` and still turns T3 alone. MB
  stays in `tether.chiral`'s up arm. Every earlier red set stands, since the
  moved defs compute the same values for a tether row.
- **Residue.** Every `E#` named is minted (`E341`, `E357`, `E379`, `E381`,
  `E385`, `E403`, `E408`). `SN29` question 12's line and the catalog row are
  named and not written.

Next step: step 0, once `E356`, `E357`, `E381` and `E385` are built; K16
and K17 before T12 is wired. `E408`'s SPEC reads `node-link-wait-after`,
`node-link-share-of`, `node-link-put-off`, `node-link-backoff-cap` and the
`(Hop r)` relink from step 3.
