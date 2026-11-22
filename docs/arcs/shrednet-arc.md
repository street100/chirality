---
node: arc-shrednet
layer: navigation
related: [arcs/README, goals/own-web, arcs/crypto-primitives-arc, arcs/native-protocol-arc, arcs/canvas-arc, arcs/native-window-arc, arcs/sys-face-arc, arcs/tool-authority-arc, arcs/substrate-floor-arc, arcs/syscall-custody-arc, banks/wire, banks/port, banks/profile, banks/capability, decisions/decision-work-ids, decisions/decision-brokers, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-18
---

# Arc: shrednet

- goals: [[goals/own-web]], condition 3: "**Shrednet, the reach.** One instance
  gets a value from another with no global namespace and no authority, through
  one socket for every protocol." The condition's five observations and its
  insecure-now table are `docs/goals/own-web.md` §Shrednet.
- ⚑ **2026-11-18, after opening: `socket` is ruled to mean an endpoint's address, IP and port as one value (`SN6`).** `SN40`'s pass re-spelled the rows the same day: the value that holds the media is the connection, and a protocol is declared through a `(profile …)` form.
- reserved element block: **none**. Rows carry arc-local ids `SN1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. The
  letter is `SN`, which occurs as a row id nowhere under `docs/`, measured
  2026-11-18.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-18 from the author's direction of that day, carried verbatim in
`docs/goals/own-web.md` §Shrednet: one fundamental for every protocol,
*"chirality sockets acrost devices and between programs"*, built now in an
insecure form whose shape is the secure form's, *"we can do the insecure
versions ready to be upgraded"*. The scope ruling it rests on is
`records/author-calls.md:784`. Every author quote in this file is scoped to
shrednet.

## Why this arc exists

Condition 3 asks for reach: a program gets a value from another program, on the
same machine or another device, through one socket type, with each protocol a
narrowing of that socket and each party reached by its identity under a rule
that puts a canvas up. `docs/goals/own-web.md` §Shrednet observation 5 adds the
invariant that makes building it now honest: every insecure value says so in
its type, and condition 4's upgrade changes that index with no caller rewritten.

It holds when two independently started programs exchange a typed value through
a connection on one machine and two devices do the same over IP; when each kind of
sending is a protocol that refuses an operation outside its set at check time;
when every frame carries the seal slot and the per-hop envelope from its first
build; when a canvas is put up by a rule and reached through the public walk of
`.planning/SHREDNET-WALKTHROUGH.md` steps 0 to 3; and when each secure upgrade
lands as its own row behind the crypto-primitives row it names.

## What the tree already holds

Measured 2026-11-18, bank first. [[banks/wire]] §1 says almost none of the wire
is built and lists `Mark`, `Parcel`, `Bus`, `Way` and `route` absent
(`docs/banks/wire.md:96`); a grep of `lib/` for `(data Mark`, `(data Parcel`,
`(data Way`, `(data Hop` and `(def route` returns only scriba's editor mark at
`prog/scriba/mark-region.chiral:20`, an unrelated homonym. [[banks/port]] Shard 8
holds `Sock` and `LSock` as one wire in two protocol states
(`lib/ports/sock.port:16-17`).

| group | what exists today | where | rung |
|---|---|---|---|
| crossings | the socket registry: `sock-listen`, `sock-accept`, `sock-send`, `sock-send-fd`, `sock-recv`, `sock-close`, `socketpair`, `poll2`, `nb-poll`, every cap linear and every error in the result sum | `lib/ports/sock.port:54-74` | DESIGNED |
| crossings | lowered: `sock-send`, `sock-recv`, `socketpair`, `sock-connect` (AF_UNIX), `nb-sock-connect-in` (AF_INET client), `sock-close`, `lsock-close`, `fd-close`, `fcntl`, `poll`, `nb-poll` | `lib/lowering/tal/crossing-wraps.chiral:32-33`, `:46-54` | IMPLEMENTED |
| crossings | `sock-send-fd`: the `sendmsg` plus `SCM_RIGHTS` floor body is built and manifest-permitted, and no routing row reaches it. `native-window/W5` holds it as `E199`, `tool-authority/TA5` takes the same routing line, and `sys-face/SF6` homes `E30`; which arc owns it is `unreviewed` at `records/author-calls.md:81` | `lib/lowering/tal/sys.chiral:403`, `lib/lowering/tal/target-linux.manifest:40`, `docs/arcs/native-window-arc.md:57`, `docs/arcs/tool-authority-arc.md:209`, `docs/arcs/sys-face-arc.md:183` | SEEDED |
| crossings | the server half: `sock-listen` and `sock-accept` have no routing row and no TAL body, and no `bind` extern exists. `sys-face/SF5` holds the three as `E29` | `docs/arcs/sys-face-arc.md:182` | SEEDED |
| crossings | receiving an fd: no `recvmsg` body, no receive-fd extern, and no arc rows one. `sys-face` says it adds no row for it | grep of `lib/` and `prog/` for `recvmsg`, `recv-fd`, `SCM_RIGHTS` hits only the send body's comment at `lib/lowering/tal/sys.chiral:397`; `docs/arcs/sys-face-arc.md:262-265` | none |
| crossings | listen-side AF_INET and UDP: `native-protocol/N3`, unstarted | `docs/arcs/native-protocol-arc.md:62` | none |
| crossings | the `Pool` region, size in the type, four crossings lowered; its memfd returns as a linear `Fd`. No crossing maps a received `Fd` into a `(Pool n)` | `lib/ports/pool.port:13-31`, `lib/lowering/tal/crossing-wraps.chiral:59-62`; [[arcs/substrate-floor-arc]] `SU10`, `SU11` | IMPLEMENTED; the map absent |
| connection | nothing. `.planning/SHREDNET-WALKTHROUGH.md:39` names what a socket is as a type, and whether one handle exists or one per caller, missing; `SN6` makes the socket an address and the handle is the connection | | none |
| frame | two codecs that frame bytes for a counterpart: the APC codec over a `Rendering` with a per-node content hash, and the Wayland wire codec | `lib/protocol/apc.chiral:120`, `lib/protocol/wire.chiral:1-5` | IMPLEMENTED, precedents only |
| frame | the field widths and the four per-medium sizes | `.planning/REACH-MODEL.md:618-633`; [[banks/wire]] Shard 6 | DESIGNED |
| narrowing | the check-time port gate, `E261`: a protocol's port set, declared in a `(profile …)` form, judged against the crossings the whole loaded composite names | `lib/typing/port-gate.chiral:1-25`, `docs/arcs/syscall-custody-arc.md:181` | ENFORCED, Phase 4 |
| narrowing | four `(profile …)` forms, all demos; zero `.profile` files, whose first instance is `canvas/G3` | `prog/demo/profile-duo.chiral:13-15`; `docs/arcs/canvas-arc.md:76` | SEEDED |
| reach | FNV-1a-64, the hash the insecure mark's digest names | `lib/protocol/apc.chiral:126-130` | IMPLEMENTED |
| reach | the mark as a typed record of `alg`, `digest`, `size`, `chunk`, minted as `E217` under `crypto-primitives/K5` in two secure regimes, unbuilt | `docs/arcs/crypto-primitives-arc.md:206`, `docs/elements/catalog.md:666` | DESIGNED |
| reach | declared data the loader checks: two `.manifest` instances | `prog/climb.manifest`, `lib/lowering/tal/target-linux.manifest` | IMPLEMENTED |
| reach | the verbs, `Hop`, `Way`, `Table`, `route`, the summary, the fourth verb, the splice | `.planning/REACH-MODEL.md:35`, `:106-113`, `:230-256`, `:286-296`, `:369-378`, `:723-729` | DESIGNED |
| party | no identity. A `Grant` *"proves permission and never proves identity"* and the tree holds no chirality-native identity model; crypto modules are refused one by `E219` | `.planning/SHREDNET-RECOVERY.md:669-684`; `docs/arcs/crypto-primitives-arc.md:218` | none |
| party | `Grant` at route formation on the canvas side, `canvas/G7`, open | `docs/arcs/canvas-arc.md:80` | none |
| party | `Secret` custody, `E40`: plaintext leaves only through `secret-reveal`, and revealed bytes are untracked until `E44` | `lib/capability/secret.chiral:1-12` | IMPLEMENTED |
| index | a data type indexed by a type brand, the precedent for the security index | `lib/memory/buf.chiral:34-35` | IMPLEMENTED |
| upgrade | the ChaCha20-Poly1305 AEAD, `aead-seal` and `aead-open`, gated by Phase 31, called by nothing outside `lib/crypto/` | `lib/crypto/poly1305.chiral:217`, `:245`; [[banks/wire]] Shard 7 | ENFORCED, unreached |
| upgrade | no hash: the permutation's steps wait on `E205`; no entropy crossing, `E215` not built | `docs/goals/own-web.md:159`; `docs/elements/catalog.md:664` | none |
| record | `native-protocol` attributes *"the shrednet mesh's identity model"* to the author, a session's reading of an IPv4 subnet table | `docs/arcs/native-protocol-arc.md:18`, `:63`; `.planning/SHREDNET-RECOVERY.md:736-737` | defect |

## What is missing, and its structure

Ten groups, in dependency order:

1. **index** owns the security index every shrednet type carries, and the rule
   for which values must hold the secure form.
2. **crossings** owns the local substrate a connection rides that no other arc
   owns: receiving an fd and mapping a received pool, plus the gate that two
   independently started programs link.
3. **connection** owns the one connection type, the socket as an address, its medium arms, `put` and `hear`, the
   parcel size per medium, and the emission discipline.
4. **frame** owns the parcel's byte layout with the seal slot and the per-hop
   envelope reserved, the audience views, and the budget check on its fields.
5. **narrowing** owns protocols as narrowings of the connection.
6. **reach** owns the insecure mark, `ask` and `give`, `Hop`, `Way`, `Table` and
   `route`, forwarding, the holdings summary, the fourth verb, and the
   introduction and splice.
7. **party** owns the identity slot, the pairing, the grant and revocation, each
   in its insecure form.
8. **rule** owns the rule layer and a canvas put up through it.
9. **upgrade** owns each secure upgrade, one row per part, each waiting on the
   crypto-primitives row it names.
10. **record** owns the corrections this arc's opening makes in other arcs: the
    `native-protocol` attribution, the mark's boundary with `E217`, and the
    naming call.

**The ownership call against neighbouring arcs.** `sock-send-fd` stays with
`native-window/W5` (`E199`) and the open call at `records/author-calls.md:81`;
`sock-listen`, `sock-accept` and the unix `bind` stay with `sys-face/SF5`
(`E29`); listen-side AF_INET and UDP stay with `native-protocol/N3`. This arc
cites each as a dependency and owns no row for them, because each is already
rostered and two arcs owning one row is the collision this stage exists to
catch. It owns the receive-fd crossing and the pool map, which no arc rosters.
`native-protocol/N9`, the crossing trait that would synthesize a TAL stub from
a declared type, is no dependency: `SN3` and `SN4` are hand TAL wrappers in the
pattern `nb-sock-recv-t` already follows, and they join N9's table if it lands.
The `.profile` file kind stays `canvas/G3`'s first instance; this arc's
protocols are `(profile …)` forms judged by the same gate, `E261`.

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| frame -> connection | against the numbering | the connection's medium arms are sized by the frame's per-medium payload and `H` (`.planning/REACH-MODEL.md:628-636`), so `SN8` and `SN10` are designed together |
| connection -> connection (`SN9`) | against | the emission discipline decides whether `put` sends or enqueues for a slot, which changes `put`'s type; it is settled before `SN7` is specced |
| upgrade -> frame | against | the reserved widths are set by crypto rows: the name at 16 or 24 B (`crypto-primitives/K5`), tags at 8 or 16 B (`records/author-calls.md:637`, `:696`), and `K47` may erase fields both ends derive. `SN36` revisits `SN10`'s layout when those settle |
| upgrade -> reach | against | `route`'s gated signature takes a `Grant` (`.planning/REACH-MODEL.md:109`) and the ruling at `:18` keeps every reachability on one model, so `SN18` carries both signatures from its first build with `SN25`'s unsigned grant in the gated one |
| rule -> narrowing | against | a rule names the protocol a value is served under, so a rule may demand a kind of sending `SN13`'s first set lacks |
| rule -> canvas arc | against, across arcs | `SN28` puts up `canvas/G1`'s canvas, which follows [[arcs/vocabulary-arc]] (`docs/arcs/canvas-arc.md:105-107`); every other rule row is reachable without it |
| crossings -> other arcs | across arcs | `SN5` closed 2026-11-22 into `E357`'s bus pair and `E397`'s ring (`docs/arcs/parts/shrednet-SN5.md`); no crossing waits on it |
| record -> reach | against | `SN16` builds the mark record `E217` defines; `SN39` writes that boundary into `crypto-primitives/K5` and `K28` before `SN16` is specced |

## REQUIREMENTS

1. **One connection.** Two independently started programs exchange a typed value
   through a connection on one machine, and two devices exchange one over IP.
   Observed: Phase 159's bus pair (`E357`, rows B1 to B7), two programs started on their own over a listening address with a pool passed by fd and mapped read-only, and Phase 179's ring (`E397`, row R1), three programs over stream links, pass; `SN29`'s phase passes two programs over a loopback tether, a value byte-equal both ways, and its step T12 (`E403` SPEC §13, `docs/arcs/parts/shrednet-SN29.md` §14, ruled at `records/author-calls.md:818`) starts the far program on the host `CHIRALITY_TETHER_FAR` names over SSH, contained, and exchanges a value with it from this machine over the IP tether, byte-equal both ways; and a census over `lib/` finds one connection type above the `Sock` and `LSock` porttypes.
   One limit stands: T12 defers when that setting is unset, names this machine, or the far host does not answer, and a deferred run observes one machine only, so two devices are observed only on a run that names a far host which answers ⚑ *said until 2026-11-22: every run is on one machine, so no suite phase observes two devices over IP (`docs/arcs/parts/shrednet-SN5.md` §5, question 9)*; the bus pair carries a frame each way and a stream parcel between its two programs (`E357` rows B6 and B7, `records/shrednet.md` SN-31).
2. **A protocol is a narrowing.** Each kind of sending is a protocol narrowing the base
   connection, and a program reaching an operation outside its protocol is refused at
   check time by `E261`. Observed: per protocol, a mutant fixture goes red at
   check, and the union of the protocols' crossing sets equals the base connection's.
3. **The frame is the secure frame.** Every parcel is the fixed length of its
   medium, and the seal slot and the per-hop envelope are present in the first
   build, carried in the clear. Observed: the codec round-trips golden bytes for
   every medium, and the budget check fails a field whose width departs
   from its line in the field table of `docs/banks/wire.md` Shard 6 ("the parcel budget tables", from `.planning/REACH-MODEL.md:618-626`).
4. **Reach by identity, under rules.** A party is reached by its identity through
   hops and by no global name, and a rule is what puts a value up. Observed:
   the public walk of `.planning/SHREDNET-WALKTHROUGH.md:84-95`, steps 0 to 3,
   runs across three local instances with a self-asserted identity; a value
   with no rule yields no hops; a canvas is put up through a rule.
5. **Insecure says so in its type, and the upgrade changes only the index.**
   Observed: a fixture passing a `insecure` value where `secure` is required is
   refused at check; each upgrade row lands with zero edits to files outside the
   producing module, counted from its diff.
6. **One account of shrednet.** The tree's statements of shrednet agree with the
   author's. Observed: zero tracked files under `docs/` attribute an identity
   model to the author's 2026-09-03 statement, and `E217`'s design names the
   insecure arm and the index as built here.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `shrednet/SN1` | the security index: an erased index whose kind has one value, `insecure`, until `SN44` adds `secure` (SN-03), carried by every shrednet type (link, parcel, frame, mark, identity, pairing, grant, pointer). A def that requires the secure form names `secure`, and a `insecure` argument fails to load; each producing module owns one index constant per part and returns it, callers naming the constant and never the literal, until its upgrade row lands (designed 2026-11-18, `docs/arcs/parts/shrednet-SN1.md`: the kind `CryptoForm`, re-spelled by `SN41` (record SN-01, `records/shrednet.md`); the one-line upgrade needs `checker-core/CK64`, and `secure`'s introduction waits on `enforcement/N54`); consumers are written polymorphic in the index, so an upgrade changes the producer's index alone. `secure` has no introduction form until an upgrade supplies one. Precedent: a type-brand index at `lib/memory/buf.chiral:34-35`. Gate: the negative fixture of requirement 5 and a census that every shrednet `data` carries the index | index | law | new | 5 | specced | `E341` |
| `shrednet/SN2` | which payloads require `secure`. The connection offers a `Secret`-taking `put` only at `secure`, so a custody value reaches a `insecure` frame only through `secret-reveal`, `E40`'s greppable exit (`lib/capability/secret.chiral:1-12`); closing the reveal path is `E44`'s information flow, cited and not taken | index | decision | connect | 5 | open | `unminted` |
| `shrednet/SN3` | `sock-recv-fd`: a new extern on `lib/ports/sock.port`, `(=> (1 s Sock) (refine I64 (> 0)) RecvFdR)`, `RecvFdR` arms `rfd-r` (bytes, one linear `Fd`, the `Sock`), `rfd-closed` (the `Sock`) and `rfd-err` (message). Lowered by a TAL body over `recvmsg(2)` (syscall 47) with one `SCM_RIGHTS` control slot and `MSG_CMSG_CLOEXEC`; a message carrying more than one fd or a truncated control (`MSG_CTRUNC`) is `rfd-err` with every received fd closed. Its `crossing-wraps` row and manifest row; the send half stays `E199`'s | crossings | port | new | 1 | built | `E339` |
| `shrednet/SN4` | `pool-map`, one writer per pool (reopened 2026-11-18, SN-02 in `records/shrednet.md`, from FD-209): only a write seal stops a hole punch and a write seal forbids new writable maps, so the creator writes and the receiver reads. The creator makes the memfd with flags 11, `ftruncate(n)`, `fallocate(0,0,n)`, maps read-write, then seals 23; the receiver checks tmpfs `f_type`, `F_SEAL_SHRINK` plus a write seal, and `st_size = n`, runs its own `fallocate(fd,0,0,n)` refusing on any error, maps `PROT_READ` `MAP_SHARED`, and returns a read-only region type; every refusal returns the `Fd`. The cost lands on `SN7`: one lane per writer, so a parcel's pool names its writer. Extends the region `substrate-floor/SU10` and `SU11` own | crossings | port | new | 1 | specced | `E349` |
| `shrednet/SN5` | the two-process gate: a suite phase that spawns two compiled programs started independently, links them through the destination's socket, a listening address (`E29`), passes a typed value, and a pool its one writer fallocated and sealed (`SN4`, one writer per pool), mapped read-only by the receiver as a `PoolView`, by fd (`E199`, `SN3`, `SN4`), and asserts both round trips byte-equal; a second run does the same across a tether to a loopback listener once `native-protocol/N3` lands | crossings | tool | new | 1 | closed | `unminted` |
| `shrednet/SN6` | the socket's name and meaning, **ruled 2026-11-18** (`records/author-calls.md`, the row opened for `SN6`): the name is `socket`, and a socket is an endpoint's address, what IP and port name today merged into one value, defined one way. The per-instance handle this arc first called the socket is a different part, and the rename pass in `SN40` re-spells it. The handle question dissolves | connection | decision | new | 1 | closed | `unminted` |
| `shrednet/SN7` | the connection type: one linear value per connection carrying one `SN1` index per part, holding its media as a closed sum whose arms are `Way`'s medium arms (`.planning/REACH-MODEL.md:287`): a local stream over a unix `Sock`, a local bus over one `(Pool n)` per writer, each peer's pool held by the others as a read-only `PoolView` (`SN4`), so a parcel's pool names its writer, and a tether over an AF_INET `Sock`. Two operations, `put` one parcel on one medium and `hear` the next parcel from any medium, readiness read by `nb-poll`; a new medium is one arm and one `.port` (`:303-305`). A profile's override of `E347`'s canonical beat values is this row's: no `(profile …)` clause carries a value, so the canonical values are defs in `beat.chiral` (`E347`'s SPEC) | connection | primitive | new | 1 | specced | `E356`, `E357` |
| `shrednet/SN8` | parcel size and `H` per medium as erased indices on the medium arm, from the per-medium table at `.planning/REACH-MODEL.md:628-633` (pool 2048 B at `H` 8, tether 1024 B at `H` 8, radio 256 B at `H` 3), so a parcel sized for one medium does not construct on another. Settles R4 and R18 (`:754`, `:768`) Audited 2026-11-19: a census of literal pairs did not hold (probes Q1-Q6 built `(Payload 7 7)` with no literal), so the hold is `payload-make` as the one introduction, complete when `enforcement/N54` keeps the constructor; until then a direct constructor call at an outside pair is the named limit | connection | law | new | 3 | specced | `E351` |
| `shrednet/SN9` | the emission discipline, settled before `SN7` is specced: `put` sends at once, or `put` enqueues and every slot of a fixed schedule emits one parcel, real or idle, with emission a total function of the schedule and the queue (`.planning/REACH-MODEL.md:439-456`). Settles R8 (`:758`), including queue overflow | connection | decision | new | 1, 4 | specced | `E347` |
| `shrednet/SN10` | the frame codec: a header of `H` fixed slots, each a link id, per-hop key material and a per-hop check at the widths `.planning/REACH-MODEL.md:620-622` and `records/author-calls.md:696` give; the payload at the medium's fixed size; an end-to-end tag slot of 16 B; padded to constant length. The `insecure` form writes key and tag slots as zeros and the frame carries `insecure`; decode is total and round-trips; golden bytes per medium | frame | primitive | new | 3 | specced | `E354` |
| `shrednet/SN11` | the frame budget check: each frame field's declared width compared against its line in the field table of `docs/banks/wire.md` Shard 6 ("the parcel budget tables", from `.planning/REACH-MODEL.md:618-626`), failing on a departure and on a field with no line. A primitive's own output size against the same table stays `crypto-primitives` requirement 7's | frame | tool | new | 3 | specced | `E355` |
| `shrednet/SN12` | the audience views of `.planning/REACH-MODEL.md:488-499`: a hop view holding its next link and the length and no payload field, a holder view holding which value is wanted, an asker view holding the value. In the `insecure` form the bytes are readable on the wire and the hop's code still has no field to name the payload. R12 and R13 (`:762-763`) are settled in its design | frame | primitive | new | 3, 4 | specced | `E358` |
| `shrednet/SN13` | what a kind of sending narrows, against a measured constraint: `E261` charges every crossing the whole loaded composite names (`lib/typing/port-gate.chiral:17-20`), so a protocol narrows only when each kind's operations live in modules naming its crossings alone, and two kinds reaching the same crossings are one protocol unless one gains a crossing of its own. First set: stream, parcel, fd handoff, pool bus, ask and give, tether | narrowing | decision | new | 2 | closed | `unminted` |
| `shrednet/SN14` | the connection's operations split along `SN13`'s modules (`docs/arcs/parts/shrednet-SN13.md:349-356`): this row builds the stream establishment module, `E357` holds the pure, `Sock` link and pool bus modules, and `SN29` the tether's establishment; and one `(profile …)` form per protocol, `stream-protocol`, `tether-protocol`, `pool-bus-protocol` and `connection-protocol`, its `(ports …)` clause the crossings that protocol's modules name, judged by `E261`. The `.profile` extension waits for `canvas/G3` | narrowing | primitive | new | 2 | specced | `E379` |
| `shrednet/SN15` | the narrowing gate: per protocol, a mutant program reaching one crossing outside its set is refused at check in Phase 4's manner, and a program importing every kind still compiles with the union of the protocols, so narrowing loses no feature | narrowing | tool | new | 2 | specced | `E379` |
| `shrednet/SN16` | the insecure mark: the record `alg`, `digest`, `size`, `chunk` of `.planning/REACH-MODEL.md:62-90`, `alg` a closed sum whose one arm today is `fnv1a-64` over `lib/protocol/apc.chiral:126-130`, the record indexed `insecure`; `give M bytes` is checked by recomputing the digest and comparing `size`; `chunk` is `whole` only. The boundary with `E217` is `SN39`. **Ruled 2026-11-22** (`records/author-calls.md:793`, option (a)): a party is the mark of its key and a socket is the mark of (party, service), so this row also builds `SN23`'s identity slot as the party mark, whose `insecure` key is self-asserted bytes the party chooses, and `.planning/REACH-MODEL.md`'s `Seal` as a party's address retires (the seal stays `E258`'s) | reach | primitive | bind | 4 | specced | `E385` |
| `shrednet/SN17` | the verbs as parcel kinds over a connection: `ask M` out, `give M bytes` back, the asker checks the bytes against `M` (`.planning/REACH-MODEL.md:35`). Whether `have` exists, R5 (`.planning/REACH-MODEL.md:755`), is settled in its design | reach | primitive | new | 4 | specced | `E391` |
| `shrednet/SN18` | the router over `SN42`'s route primitive: `Hop`, `Way` with arms `w-held`, `w-bus`, `w-peer`, `w-tether` (and `w-near` left unbuilt per `.planning/REACH-MODEL.md:311-313`), `HopTable` (REACH-MODEL's `Table`, spelled by `SN41`) read from a `.manifest` the loader checks, and `route` total over `Way` with refusal `none` from a router answering `(Maybe (Route S))` (`SN42`'s audited re-spelling of `:286-296`'s empty hop list). Both signatures of `:108-109` from the first build, the gated one taking `SN25`'s grant | reach | primitive | new | 4 | specced | `E381` |
| `shrednet/SN19` | forwarding: a hop reads its own slot (in the clear today), sends the remainder on the link that slot names, and re-pads the header to constant length (`.planning/REACH-MODEL.md:280-282`, `.planning/REACH-MODEL.md:589-603`); a bounded replay cache with expiry keyed by the slot's FNV-1a-64. Gate: a parcel crosses three local instances and each hop's log shows only its next link. From `E358`'s SPEC §5: until `enforcement/N54`, the open constructors can build a slot-0 key or check of the wrong width, so the replay cache keys on the decoded slot's widths as `E354` checks them, never on a view built by hand | reach | primitive | new | 4 | specced | `E397` |
| `shrednet/SN20` | the holdings summary: a Bloom filter over held marks at about 10 bits per mark and a 1% false positive rate, published as a document with its own mark and fetched by `ask` (`.planning/REACH-MODEL.md:369-378`); `route` reads summaries out of `Table`. R14 and R15 (`.planning/REACH-MODEL.md:764-765`) are settled in its design | reach | primitive | new | 4 | specced | `E405` |
| `shrednet/SN21` | the fourth verb and the pointer: ask by party mark for a party's pointer `{key, index mark, sequence, expiry, signature}`, the party mark being its key's `K5` mark (`records/author-calls.md:793`, ruled (a)) (`.planning/REACH-MODEL.md:680-691`, `.planning/REACH-MODEL.md:723-726`), the signature slot reserved and empty, the pointer indexed `insecure`; freshness held as expiry plus the highest sequence seen per party mark, which bounds rollback and does not close it (R23, `.planning/REACH-MODEL.md:773`). This is the walkthrough's public steps 0 to 3 | reach | primitive | new | 4 | specced | `E402` |
| `shrednet/SN22` | the gated path of `.planning/REACH-MODEL.md:230-256`: a ceremonial route, an introduction carried on it naming a splice and a one-time secret, and a splice holding two link fields and no key field that joins two half-routes; built over local hops in the `insecure` form. R20 and R21 (`.planning/REACH-MODEL.md:770-771`) are settled in its design | reach | primitive | new | 4 | open | `unminted` |
| `shrednet/SN23` | the identity slot: a party's seal as a fixed-width value in a shrednet module; `lib/crypto/` cannot hold it, since `E219` refuses it there (`docs/arcs/crypto-primitives-arc.md:218`); the `insecure` form is self-asserted bytes the party chooses. This is the slot `.planning/SHREDNET-RECOVERY.md:152` asks for, *"a chirality native crypto identity model"*, in its insecure form. **Merged into `SN16`, 2026-11-22** (`records/author-calls.md:793`, option (a)): the party's address is the mark of its key | party | primitive | new | 4 | closed | `unminted` |
| `shrednet/SN24` | the pairing as a plain code exchange: two instances compare a short code carried out of band and record a link; the record holds the two-code scheme's fields, the rotating code's generator state and the sync code (`.planning/SHREDNET-WALKTHROUGH.md:54-64`), and the `insecure` form compares the code as plain bytes | party | primitive | new | 4 | specced | `E404` |
| `shrednet/SN25` | the unsigned grant: a `Grant` that proves permission and names no holder (`records/author-calls.md:620`), checked at route formation as bearer bytes the endpoint issued, indexed `insecure`. Request honouring and ownership on the canvas side stay `canvas/G7`'s | party | primitive | new | 4 | specced | `E401` |
| `shrednet/SN26` | revocation, which no file mechanises (`.planning/SHREDNET-WALKTHROUGH.md:104`): a grant or a pairing revoked by the endpoint ceasing to honour it, the peer never consulted, on `docs/decisions/decision-brokers.md:73-78`; the `insecure` form is a revoked list at the endpoint | party | decision | new | 4 | open | `unminted` |
| `shrednet/SN27` | the rule form: declared data in a `.manifest` the loader checks, each rule naming a served value by mark, its reachability (open, or gated with the grant it accepts), the protocol it is served under and the ways it answers on; a value with no rule has no route that yields hops. This is the configurable layer of `.planning/SHREDNET-RECOVERY.md:171` | rule | primitive | new | 4 | open | `unminted` |
| `shrednet/SN28` | a canvas put up through a rule: program A serves `canvas/G1`'s canvas under an `SN27` rule, program B reaches it by seal through `SN21` and renders it on the terminal host; waits on `canvas/G1` and `G2` | rule | law | connect | 4 | open | `unminted` |
| `shrednet/SN29` | the tether medium in the `insecure` form: the `w-tether` arm over the built AF_INET client (`E129`, `lib/lowering/tal/crossing-wraps.chiral:50`) and `native-protocol/N3`'s listen side, each tether site greppable as `E40` counts reveal sites (`.planning/REACH-MODEL.md:148-160`). IP routers never appear in a route | connection | port | connect | 1, 4 | specced | `E403` |
| `shrednet/SN30` | upgrade, the seal: the frame's end-to-end slot filled by the ChaCha20-Poly1305 AEAD (`crypto-primitives/K58`, `aead-seal` at `lib/crypto/poly1305.chiral:217`) and each per-hop slot by the duplex's 8 B check (`K19`, `E244`); nonces under `K30`, keys under `K36` (`E214`), link keys from `SN34`; frames and links move to `secure`. Waits on `K58`, `K19`, `K30`, `K36` | upgrade | primitive | connect | 3, 5 | open | `unminted` |
| `shrednet/SN31` | upgrade, hops that learn nothing: a per-hop key derived from the route key and a nonce on ceremonial routes, the wide-block payload pass (`crypto-primitives/K26`), the header's asymmetric element where a route needs one (`K32`), and the forwarding path declared per-hop with no public-key call (`K33`); `SN19`'s readable slot becomes an opened one. Waits on `K26`, `K32`, `K33` | upgrade | primitive | new | 4, 5 | open | `unminted` |
| `shrednet/SN32` | upgrade, the mark: `alg` gains `E217`'s seam and keyed names over SHAKE256 and the duplex, and `chunked n` arrives with the tree mode and its inclusion proof; marks move to `secure`. Waits on `crypto-primitives/K5` (`E217`), `K6`, `K29`, and `E205` beneath them | upgrade | primitive | connect | 4, 5 | open | `unminted` |
| `shrednet/SN33` | upgrade, the identity and the pointer: the seal bound to a key (`crypto-primitives/K42`), the pointer signed (`K9`) and converted to a tag at the receiver (`K46`), the published value's commitment (`K50`), after REACH-MODEL §4 and §11 are corrected (`K75`). Waits on `K42`, `K9`, `K46`, `K50`, `K75` | upgrade | primitive | connect | 4, 5 | open | `unminted` |
| `shrednet/SN34` | upgrade, the pairing: the ceremony and the two-code scheme over the PAKE (`crypto-primitives/K12`), entropy drawn once per identity (`K18`, `E215`), and the combiner (`K11`); which construction of `.planning/REACH-MODEL.md:269-273` is `records/author-calls.md:666`, `unreviewed`. Waits on `K12`, `K18`, `K11` | upgrade | primitive | connect | 4, 5 | open | `unminted` |
| `shrednet/SN35` | upgrade, the grant: the key match proved across the wire without revealing the key (`crypto-primitives/K31`, open, research `KS6` owed). Waits on `K31` | upgrade | primitive | connect | 4, 5 | open | `unminted` |
| `shrednet/SN36` | upgrade, shrinking the post-quantum bundle: `SN10`'s layout revisited against wire erasure (`crypto-primitives/K47`), plaintext minimization inside the compression fence (`K48`, `K49`) and size-class padding (`K70`); no field changes width without `SN11` passing. Waits on `K47`, `K48`, `K49`, `K70` | upgrade | decision | connect | 3, 5 | open | `unminted` |
| `shrednet/SN37` | revisit `native-protocol`: `docs/arcs/native-protocol-arc.md:18` and `:63` attribute *"the shrednet mesh's identity model"* to the author's 2026-09-03 statement, which reads *"shrednet as base idea to pull from"* (`.planning/SHREDNET-RECOVERY.md:736-737`, rows 1 and 2). The revisit corrects both lines and re-reads `N4`'s reference class against them | record | decision | new | 6 | open | `unminted` |
| `shrednet/SN38` | the author's naming ruling made tracked: `.planning/SHREDNET-RECOVERY.md:111-123`, *"name them for chirality"*, holds in no tracked file. Its home is the decision `SN6`'s ruling writes, and every shrednet type name is checked against it | record | decision | new | 6 | open | `unminted` |
| `shrednet/SN39` | revisit `crypto-primitives/K5` (`E217`) and `K28`: the mark record is built here with an insecure `fnv1a-64` `alg` arm and the `SN1` index; `E217`'s two regimes become `secure` values of that record, and `K28`'s closed sum admits the insecure arm. Settles which arc owns the record's shape before `SN16` is specced | record | decision | new | 5, 6 | closed | `unminted` |
| `shrednet/SN40` | the connection skeleton: one closed record whose fields are every established part of a connection (the two ends, the socket, the route of nodes, the protocol, one `SN1` index per part). Settled 2026-11-18 by the author: a **node** is a member of a route, its client end, its destination end or a hop, and never the running instance; a **socket** is the destination's address, IP and port as one value (`SN6`); a **protocol** is the kind of sending, the part this arc's narrowing rows first called a profile, still declared through the `(profile …)` gate `E261` judges. The ordered nodes from client to destination are the **route**, ruled 2026-11-18 by the author, who places route beside `mark` and `seal` as a primitive (`SN42`). What `.planning/REACH-MODEL.md:52` drops is IP's route, a location every router re-decides; the sender-written hop list of `:280-296` is this route. The end node is spelled `destination` in full (author, 2026-11-18). No per-program handle part exists: `.planning/SHREDNET-WALKTHROUGH.md:36`'s server that "mints a socket" mints its address, which fits the ruling as written; `:49`'s "per-caller handle" is the connection; and the media a hop crosses are already named, `.planning/REACH-MODEL.md:142`'s bus and `:286-287`'s tether, each a `Hop` reached by a `Way`. Every connection has the same fields, with configuration filling them and never adding one. Each part has one printed form through `lib/surface/pretty.chiral`'s round trip, so anyone told about a connection can look at each part; a party sees every field, and a field it does not hold prints as opaque, which is how the skeleton survives `SN31`'s hops that learn nothing. Includes the re-spelling pass over this arc's rows, run 2026-11-18: "the socket" meaning a handle became the connection, the `socket` group became `connection`, and profile became protocol except in the `(profile …)` form's name and the `.profile` file kind | connection | law | new | 1 | specced | `E394` |
| `shrednet/SN41` | the name check: every shrednet type and part name, `SN1`'s first (ruled by the design: kind `CryptoForm`, values `insecure` and `secure`, since `seal` is `E258`'s and grid holds `clear`), compared against the names the tree already assigns, a collision failing the check. Measured 2026-11-18: `node` is the author's word for a member of a route: the client end, the destination end, or a hop (ruled 2026-11-18), while `canvas/G1` types its tree `(-> Env State Node)` (`docs/arcs/canvas-arc.md:74`); `(data Mark` exists at `prog/scriba/mark-region.chiral:20`; `seal` carries three meanings in `.planning/REACH-MODEL.md` (a party's address at `.planning/REACH-MODEL.md:682`, the act of encrypting at `.planning/REACH-MODEL.md:123`, and `SN1`'s former `sealed`, now `secure`); `port` is the crossing boundary and `host` is `canvas`'s surface placer, so neither may name a network part | record | tool | new | 6 | specced | `E342` |
| `shrednet/SN42` | the route primitive, with routing's one focal point: a **router** is a pure total function from a request to a **route**, the decision as a value, with refusal `none` from `(Maybe (Route S))` and never a throw (a route has at least one node, so the empty route is no route; audited 2026-11-19); everything downstream follows the route and decides nothing. The tree holds three routers of this shape already: `E70`'s crossing routing table (`lib/lowering/tal/crossing-wraps.chiral:1`, a crossing call to its wrapper, one step), prapanca's chatter router (`prog/prapanca/chatter/router.chiral:1-12`, "a PURE, TOTAL, DETERMINISTIC function" from a message to a pipeline, one step), and `.planning/REACH-MODEL.md:286-296`'s `route`, total over `Way`, refusal an empty hop list, many steps. The design decides whether the primitive covers the one-step routers or only the many-step one, and where it lives outside `shrednet`; `SN18` consumes it, and a node reads only its own step (`SN12`'s hop view) | reach | primitive | new | 4 | built | `E350` |
| `shrednet/SN43` | the peer-credential crossing: `getsockopt(SO_PEERCRED)` on any connected unix `Sock` (from connect, accept or a socketpair), returning the peer's pid, uid and gid as a value, the local party fact `SN23`'s insecure identity can carry on one machine. A tether has no kernel credential, so it never stands alone as identity. Its own crossing sweep: a cell the kernel writes (`memory-discipline/M16`), a pid that can be reused before it is read, and `SO_PASSCRED` refused because it autobinds an abstract name (`docs/arcs/parts/sys-face-SF5.md` §5 question 13, which ruled it a separate row, 2026-11-18) | crossings | port | new | 4 | specced | `E386` |
| `shrednet/SN44` | `secure` enters the kind: `(secure)` joins `(data CryptoForm () (insecure))` once `enforcement/N54` keeps each shrednet data's constructors in its producing module, and before `SN30`'s first upgrade. Carries requirement 5's seat fixture: an `insecure` value passed where `secure` is named fails to load. Until it lands any type naming `secure` is refused at load, so no caller can mint a secure-indexed value (SN-03, `records/shrednet.md`, probes H1b to H1d against S1 to S3) | index | law | new | 5 | open | `unminted` |
| `shrednet/SN45` | the cover mix, `.planning/REACH-MODEL.md:757`'s R7: what an idle beat carries, where it sits between useful filler and pure padding, and whether it is a constant or a profile's choice. `SN9`'s design (`docs/arcs/parts/shrednet-SN9.md`) fills idle beats and leaves their content to this row | frame | decision | new | 3, 4 | open | `unminted` |
| `shrednet/SN46` | priority classes for `SN9`'s per-beat pick, one class per kind of sending once `SN13` names the kinds; the pick serves sources in turn today, and a class changes which source fills a beat, never the wire rate | connection | law | new | 2, 4 | open | `unminted` |
| `shrednet/SN47` | the packer: `CL5`'s useful padding (`.planning/DISPATCH-QUEUE.md:599`, the author's direction 2026-10-03), streams packed into fixed parcels with per-stream order inside, as the filler `SN9`'s beat sends. `CL5` reads cover as opt-in while `SN9`'s decision 2 makes the fixed schedule canonical by the rulings at `records/author-calls.md:605` and `:612`; the types are the same either way, and this row's design states the canonical default | frame | primitive | new | 3 | open | `unminted` |
| `shrednet/SN49` | the give's way back: a `give` travels a route the asker supplies, and `.planning/REACH-MODEL.md`'s single-use reply block (`Surb`) has no way built or rostered. Found 2026-11-19 by `SN12`'s design (`docs/arcs/parts/shrednet-SN12.md`), whose destination view hands the payload alone with no return route | reach | primitive | new | 4 | open | `unminted` |
| `shrednet/SN48` | shrednet mints its capabilities under `docs/decisions/decision-capability-model.md`: route and socket capabilities as types this arc's modules own, facets that narrow them, revocation through `enforcement/N89`, and the wire form a capability takes when it leaves the process, a sealed or MACed token. Beside `SN26` (revocation by the endpoint). **Blocking condition**: `enforcement/N57` | frame | primitive | new | 3 | open | `unminted` |
| `shrednet/SN50` | a dialed stream relinks after a drop: a joined route whose first hop is a dialed stream (a slot-range `nl-stream`) stays down once the stream drops, because `SN29`'s Shape M2 relinks tethers at every open and nothing relinks streams; since `SN-55` (`docs/arcs/parts/shrednet-SN18.md` §17) a joined party is never served from `peers-heard`, so its way answers `none` until a relink. Found 2026-11-22 by `SN-55` as unhomed residue | reach | law | connect | 1, 4 | designed | `unminted` |
| `shrednet/SN51` | the program's failure report: on `mc-mismatch` the program looks up the route it handed `asker-put` from the asker view's mark and calls `E381`'s `hop-table-fail` with the mark and that route; no row covers that lookup or the call site (`SN-62`, `SN-64`; `docs/arcs/parts/shrednet-SN17.md` §18). Found 2026-11-22 by `SN-64` as unhomed residue | reach | law | connect | 4 | minted | `E391` |
| `shrednet/SN52` | a signpost liar recorded: `E402`'s signpost whose key fails its party mark is a lie no failed-route record reaches (`SN-62`'s record is written only on a give's `mc-mismatch`, `SN-66`); the signpost path owes the same record or a stated reason it needs none. Found 2026-11-22 by `SN-66` as unhomed residue | reach | law | connect | 4 | designed | `unminted` |

### Coverage

Run 2026-11-18 over the roster above.

| requirement | rows |
|---|---|
| 1 one connection | `SN3`, `SN4`, `SN5`, `SN6`, `SN7`, `SN9`, `SN29`, `SN40` |
| 2 narrowing | `SN13`, `SN14`, `SN15`, `SN46` |
| 3 the secure frame | `SN8`, `SN10`, `SN11`, `SN12`, `SN30`, `SN36`, `SN45`, `SN47` |
| 4 reach by identity, under rules | `SN9`, `SN12`, `SN16` to `SN29`, `SN31` to `SN35`, `SN42`, `SN43`, `SN48`, `SN49` |
| 5 the index | `SN1`, `SN2`, `SN30` to `SN36`, `SN39`, `SN44` |
| 6 one account | `SN37`, `SN38`, `SN39`, `SN41` |

Every requirement is named by at least one row, and every row names at least one
requirement. Thirty-nine rows: thirty-two are built now in the insecure form or
settle a decision the build needs (`SN1` to `SN29`, `SN37` to `SN39`), and seven
are upgrades waiting on crypto-primitives rows (`SN30` to `SN36`). Requirement 4's
observation also waits on `canvas/G1` through `SN28`, and requirement 1's on `E339`, `E349` and `E356`
through `E357`'s bus pair, and on `native-protocol/N3` through `SN29`.

Origins against the held-today table: `SN16` is `bind` because FNV-1a-64 is built
at `lib/protocol/apc.chiral:126-130` and lacks a mark around it; `SN2`, `SN28`,
`SN29`, `SN30` and `SN32` to `SN36` are `connect`, each joining a built or rostered
thing (`E40`, `canvas/G1`, `E129` with `N3`, `aead-seal`, the crypto rows) to this
arc's types; every `new` row names work the table shows absent. No row takes a
crossing another arc rosters: `sock-send-fd`, `sock-listen`, `sock-accept`, `bind`
and listen-side AF_INET are cited dependencies.

## Resume state

**Where a session picks up.** `SN1`, `SN6`, `SN9` and `SN39` first: the index
every row consumes, the socket's meaning, the emission discipline that fixes
`put`'s type, and the mark's boundary with `E217`. `SN6` is ruled, the
rest are design. Then `SN3`, `SN4`, `SN8`, `SN10`, which need
nothing from another arc.

**What blocks the arc.** `SN5` closed into `E357` and `E397` (both
built pieces it waited on, `E199` and `E29`, are built); `SN29`
waits on `native-protocol/N3`; `SN28` waits on `canvas/G1` and `G2`. Each upgrade
row names its crypto-primitives rows. Measured 2026-11-18:
`lib/lowering/tal/crossing-wraps.chiral` routes no `sock-send-fd`,
`sock-listen` or `sock-accept`, no extern receives an fd, and no crossing maps a
received pool.
