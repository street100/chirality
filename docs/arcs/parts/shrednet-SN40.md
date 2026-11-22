---
row: shrednet/SN40
arc: shrednet
title: the connection skeleton; one unrestricted record of every established part (client, destination, socket, route, protocol), each field held or opaque, read from E357's connection, which gains the parts it lacks; the service's type and socket-of; one printed form per part
kind: law
origin: new
req: 1
status: audited
updated: 2026-11-22
---

# shrednet/SN40: the connection skeleton

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
> `pack.py --start` scaffolded it and moved the roster row to `designed`
> (`docs/arcs/shrednet-arc.md:208`).

## 1. The obligation

- **The row:** every connection has one fixed set of established parts, the two
  ends, the socket, the route of nodes and the protocol, each with its `SN1`
  index; configuration fills them and never adds one; anyone told about a
  connection can look at each part through one printed form; a field the
  viewer does not hold prints as opaque (`docs/arcs/shrednet-arc.md:208`).
  Three questions other designs left here are settled with it: the service's
  type and `socket-of` (`SN39` question 11, `docs/arcs/parts/shrednet-SN39.md:285`;
  `SN16` question 11, `docs/arcs/parts/shrednet-SN16.md:389`), the mark's
  printed form (`SN16` question 17, `:395`), and who carries a peer credential
  into a connection (`SN43` question 11, `docs/arcs/parts/shrednet-SN43.md:269`).
  `SN14` question 9 (`docs/arcs/parts/shrednet-SN14.md:308`) and question 11
  (`:310`) also wait on this row.
- **Serves:** requirement 1 of [[arcs/shrednet-arc]], *"One connection. Two
  independently started programs exchange a typed value through a connection
  on one machine, and two devices exchange one over IP"*, whose census finds
  *"one connection type above the `Sock` and `LSock` porttypes"*
  (`docs/arcs/shrednet-arc.md:138-141`). The row's re-spelling pass served
  requirement 6 and is already run (`:15`).
- **Goal:** [[goals/own-web]], condition 3 (`docs/goals/own-web.md:43`).
- **The rulings it applies, each scoped as written:** a socket is an
  endpoint's address, IP and port as one value, and *"all established parts of
  that connection (e.g. client and socket) are things someone can go look at
  with the skeleton staying the same always"* (`records/author-calls.md:785`);
  a party is the `K5` mark of its key and a socket the mark of (party, service)
  (`:793`, ruled (a)); no coined part, the tree's vocabulary names it (`:798`);
  node, route, client and destination as the arc row states them (`:208`).

## 2. What the tree holds

Measured 2026-11-22 at `68888a50`, reading and probing only.

**Bank.** No bank holds the connection. [[banks/wire]] lists the parts this
row assembles as design (`docs/banks/wire.md:96`), [[banks/port]] holds the
kernel `Sock` the skeleton never names (Shard 8, `lib/ports/sock.port:16-17`),
and [[banks/profile]] holds the `(profile …)` form a protocol is declared
through. Every part is already some other row's: this row adds the record
that holds them together, its printed form, and `socket-of`. No shard is owed:
the skeleton is a record over parts each bank already places.

| what exists | where | rung | reached by |
|---|---|---|---|
| the linear connection: `Connection ((l CryptoForm) (n I64) (h I64))`, `(connection (link I64) (source I64) (onward (List (refine I64 (>= 1) (<= 65534)))) (1 live Unit))`; its other parts and printed form named a non-goal left here | `docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:190`, `:57-58`; `docs/arcs/parts/shrednet-SN7.md:395` (decision 26, *"`SN40` ... reads this row's fields (link, source, onward ids, the token) as its route and its link part"*), `:421-422` | DESIGNED, SPEC audited, unbuilt | nothing |
| `connection-open`: a `(Route I64)` of link ids, the first step the first link, the rest the onward ids; refuses an absent link, a pair that does not fit the arm, an onward id outside 1 to 65534, more than `h - 1` onward steps; `ConnectionOpenR` carries the connection and the table | E357 SPEC `:195`, `:192` | DESIGNED | nothing |
| the link arms, one per medium: `nl-stream`, `nl-bus`, `nl-tether` | E357 SPEC `:186` | DESIGNED | nothing |
| `(Party l)` and `(Socket l)` over `(Mark l)`, constants `party-crypto-form` and `socket-crypto-form`, readers `party-mark` and `socket-mark`, the one introduction `mark-make`, the 8 B word encoder `mark-digest-word`; `socket-of` and the service's type a non-goal left here | E385 SPEC `:191`, `:201-202`, `:209-234`, `:38`; `docs/arcs/parts/shrednet-SN16.md:289-296` (Shape S1: *"`SN40` adds `socket-of` to this module with the service's type"*) | DESIGNED, SPEC audited, unbuilt | nothing |
| the socket's shape: *"a mark of the party's name followed by a length-delimited service, held as `(Socket l)`"* | `docs/arcs/parts/shrednet-SN39.md:285` | audited | `SN16` |
| only `mark.chiral` cases over an algorithm or chunking arm; census N1 counts any other module naming `fnv1a-64` or `ch-whole` | E385 SPEC `:31-32`, `:182-183` | DESIGNED | nothing |
| a socket is no way's key: *"the router reaches the party, and the socket is a field of the connection"* | `docs/arcs/parts/shrednet-SN18.md:370` (decision 3) | audited, minted `E381` | nothing |
| `hop-route-links`: the router's `(Route (Hop r))` mapped to the `(Route I64)` `connection-open` takes | `docs/arcs/parts/shrednet-SN18.md:356-358` | audited | nothing |
| the route primitive: `(data Route ((S (type 0))) (route-of (first S) (rest (List S))))`, `route-next` | `lib/prelude/route.chiral:21-22`, `:28` | IMPLEMENTED (`E350`) | nothing outside its gate |
| the kinds of sending: `stream-protocol`, `tether-protocol`, `pool-bus-protocol`, and `connection-protocol` as the base whose set every kind module names | `docs/arcs/parts/shrednet-SN13.md` decisions 2 and 12 (`:363`, `:373`); `docs/elements/catalog.md:810` (`E379`) | DESIGNED, `E379` SPEC audited | nothing |
| *"the protocol value a connection carries (`SN40`'s field) ... each names one of these four forms"*, DEFERRED here | `docs/arcs/parts/shrednet-SN14.md:310` | audited | |
| *"a stream link's socket is a pathname `Str` ... the typed socket value ... replaces it when it lands"*, DEFERRED here | `docs/arcs/parts/shrednet-SN14.md:308` | audited | |
| the peer credential, `PeerCredR` with pid, pidfs inode, uid, gid and the `Sock` on every arm; a tether has none; its carrier into a connection DEFERRED here | E386 SPEC `:249-255`; `docs/arcs/shrednet-arc.md:211`; `docs/arcs/parts/shrednet-SN43.md:269` | DESIGNED, SPEC audited | nothing |
| the frame: `H` slots of link id, key material and check, the payload, the tag; no field names a socket or an end | `docs/arcs/shrednet-arc.md:178` (`SN10`, `E354`) | DESIGNED | |
| the destination's view: the holder's view holds what the ask carries of the mark *"and no field naming the asker or its route"* | `docs/arcs/parts/shrednet-SN12.md:248` (decision 2, `E358`); `docs/arcs/parts/shrednet-SN17.md:65`, `:300-301` | SPEC audited (`E358`); audited, minted `E391` | `SN17` |
| connections opened with no party: `Asked` holds one connection per (link, row), opened on first use, over a one-step route to whoever holds the mark, and `Giving` one per (link, row), and the holder answers *"over `(route-of link nil)` on the heard link"*, naming no asker | `docs/arcs/parts/shrednet-SN17.md:272-274`, `:239` (decision 7), `:281-282` | audited, minted `E391` | nothing yet |
| `E379`'s subject opens a connection between two programs that hold no party: *"`connection-open` on the connect's link with a one-step route"* | `docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md:231`; its target copies each row's type from `E357`'s landed head (`:162-163`) | SPEC audited | nothing yet |
| the term printer, one printer whose output is source; *"E146 (value -> source) uses THIS printer"* | `lib/surface/pretty.chiral:12-15`, `pp-term-doc` at `:452` | IMPLEMENTED (`E181`) | `lib/typing/diag.chiral`, `lib/lowering/compile-front.chiral` |
| `Term`'s literal formers are `t-lit-i` and `t-lit-s`; no `Bytes` literal | `lib/surface/syntax.chiral:34-35` | IMPLEMENTED | |
| the s-expression reader, `read-all-forms` to `Sexp` (`s-list`, `s-sym`, `s-i64`, `s-str`) | `lib/surface/sexp.chiral:12-16`, `:286` | IMPLEMENTED | the elaborator, judges |
| the value-to-source serializer for manas values | `docs/elements/catalog.md:466` (`E146`) | design | nothing |
| every data under `lib/protocol/shrednet/` takes `CryptoForm` first; a producer owns one four-item constant per part | `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:30-31`, `:147-149`; `docs/arcs/parts/shrednet-SN1.md:258` (decision 6, one index per part) | DESIGNED | |
| the name check and its reserved words | `docs/arcs/parts/shrednet-SN41.md:224-231`, `:270` (`E342`) | DESIGNED | |

**Probes.** Run on the promoted `bin/chirality-bin` through
`tools/contain/contain.sh -m 1024`, one at a time, each root resolved by
`chirality_blob_file "<overlay>:lib:prog"` over an overlay outside the tree
holding `E341`'s kind (`(data CryptoForm () (insecure))`), `E385`'s Step 1 and
Step 2 text as its SPEC writes them (`:133-154`, `:173-283`), with `socket-of`,
`mark-alg-word` and `mark-chunk-word` appended to the mark module, and §5's
`skeleton.chiral` and `skeleton-print.chiral`. **Measured, unpinned.**

| # | form | result |
|---|---|---|
| P1 | a skeleton with every field `sf-held` (two parties from `party-of`, a socket from `socket-of` over service `canvas`, `(route-of 3 (cons 5 (cons 7 nil)))`, `pr-stream`) and a hop's skeleton with only `(sf-held (route-of 5 nil))`, both printed through `pp-term-doc` and `doc->str 80`; `socket-of` compared on equal and on differing service | compiles, prints both; the socket mark's size is 38, the 24 B party name plus the 8 B count plus 6; equal inputs give one digest, `canvas` against `canvaz` two. Exit 42, peak 41 MB. The record's field binder `socket` loads beside `E385`'s constructor `socket` |
| P2 | `E357`'s `Connection` with the four parts added and two parameters, `((l CryptoForm) (k CryptoForm) (s CryptoForm) (n I64) (h I64))`, its token linear; `connection-skeleton-of` casing it, answering the skeleton and the connection rebuilt in one `ConnectionSkeletonR` | compiles and runs, the skeleton's route reads `(route-of 3 (cons 5 (cons 7 nil)))` from link 3 and onward `(5 7)`; exit 42, peak 41 MB |
| P2b | P2 with the destination party placed at the skeleton's socket field | `load: type mismatch` |
| P3 | each skeleton's text read back by `read-all-forms`, compared to the tree the `Term` gives (a constructor with arguments to an `s-list` headed by its name, a nullary one to its name, `t-lit-i` to `s-i64`, `t-lit-s` to `s-str`) | both equal, one form each; exit 42, peak 47 MB |
| P4 | P3's root under `(profile skp-p (ports) (target skp-svc))` | compiles: the skeleton, mark and printer modules with `surface/pretty`, `surface/syntax` and `surface/sexp` name no crossing. Its twin importing `protocol/render` is refused: `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile skp-p` |

No mutant was run at this stage. The audit's change to K1, the connection's
ends and socket as `SkeletonField`s, is unprobed: its field types are P1's
and its record form P2's, and the SPEC's first probe re-runs P2 at it.

**Prior art.** FD-118 (`records/findings.md:4087`, `:4091`) pins the shape of
`socket-of`: SFS's *"HostID is a cryptographic hash of that key"* and the
server's location (SFS99:277), and SPKI/SDSI's fully qualified name, a key
hash followed by local names (RFC2693:632). A service chosen by the party and
hashed with the party's name is SDSI's local name under a key, with no
registry. Queries of `records/findings.md` for `5-tuple`, `five-tuple`,
`socket pair`, `RFC 9293`, `RFC 793`, `virtual port`, `onion service`,
`getpeername` and `netstat` matched nothing. Owed, unpinned: TCP names a
connection by its socket pair and a flow by the five-tuple with the protocol
(RFC 9293), the conventional description record this skeleton replaces; and
Tor's onion service, whose virtual port sits beside the key-derived address
and outside it, the opposite choice from `:793`'s.

## 3. The delta

1. **No record of a connection's parts.** `E357`'s connection holds the route
   as link and onward ids, a source and a token; it holds no end, no socket and
   no protocol, and as a linear handle it cannot be told to anyone.
2. **No `socket-of`, no service type.** `(Socket l)` has a type, a constant
   and a reader, and no producer outside the open constructor.
3. **No protocol value.** The kinds exist as `(profile …)` forms, judged at
   check time; nothing names a connection's kind at run time.
4. **No held-or-opaque field.** Nothing lets a viewer hold some parts of a
   connection and show the rest as present and not held.
5. **No printed form** for a mark, a party, a socket, a route or the record.
6. **Four deferred questions unanswered:** the credential's carrier, the
   pathname against the socket, the protocol value's form, the mark's print.

The re-spelling pass the row includes is done: the arc's ⚑ records it
(`docs/arcs/shrednet-arc.md:15`), no row uses "the socket" for a handle
(grep, `:174` and `:208` alone), and two rows still say "a profile's" for the
form's choice (`:175`, `:213`), residue for the session.

**Verdict:** a real delta, one element, and a revisit of `E357`'s SPEC.

## 4. The shapes

Five forks. The tree settles none of them.

### Fork K: how the record relates to `E357`'s connection

- **K1, the connection gains the parts it lacks; the skeleton is read from
  it.** `Connection` takes `client` and `destination` as
  `(SkeletonField l (Party k))`, `socket` as `(SkeletonField l (Socket s))` and
  `protocol` as `(Protocol l)` beside its link, onward, source and token. An end
  or a socket the opener does not know is `sf-opaque` in the connection itself:
  `E391`'s asker opens to whoever holds a mark and its holder answers an asker
  it cannot name, and `E379`'s subject holds no party (§2), so a connection
  whose every end is held cannot be what `connection-open` requires.
  `connection-skeleton-of` reads the fields, with the route built from link and
  onward, into an unrestricted `ConnectionSkeleton` and hands the connection
  back (P2; the field types are P1's, the plain-party form P2 measured).
  - *Costs:* a revisit of `E357`'s SPEC: two parameters `k` and `s` on
    `Connection` and on each sum carrying it, three arguments on
    `connection-open`, one reader and one result data, and new arguments at
    every `connection-open` call `E379` and `E391` write. `E357` is unbuilt, so
    the cost is text.
  - *Forbids:* a connection missing a field, and a skeleton apart from its
    connection's facts. Each fact is stored once, in the connection.
- **K2, the connection carries the skeleton whole, in place of link and
  onward.** The route lives only in the record.
  - *Costs:* the told form needs opaque fields (Fork O), so a carried skeleton
    admits an opaque route `connection-put` cannot follow; a second, bare record
    of the same fields would be needed for the carried form.
  - *Forbids:* nothing K1 permits that is wanted.
- **K3, the skeleton beside the connection.** The caller builds it from the
  same route and the ends, and nothing carries it.
  - *Costs:* none in `E357`. The route is held twice, and nothing ties a
    skeleton to the connection it describes; this is the duplication the
    dispatch forbids.
  - *Forbids:* nothing; it permits a skeleton of a connection that does not
    exist.
- **K4, the parts in `HopTable`, keyed by source.** Rejected: the table is what
  an instance knows (`records/author-calls.md:798`);
  a connection's parts would sit apart from its handle and outlive it.

### Fork S: the service's type

- **S1, bytes the destination chooses.** `socket-of` takes the party and a
  `Bytes`, and hashes the party's 24 B name, the service's count as 8 B
  little-endian through `mark-digest-word`, then the service.
  - *Costs:* nothing new; the count's encoding is the mark's own word.
  - *Forbids:* two services whose bytes run into each other: the count fixes
    the cut. Total over every `Bytes`, the empty one included.
- **S2, a number, as an IP port.**
  - *Costs:* SN39's shape is length-delimited (`shrednet-SN39.md:285`), which
    a fixed-width number does not need; well-known numbers are a registry, an
    authority against goal condition 3; `port` is reserved
    (`shrednet-SN41.md:262`).
  - *Forbids:* names.
- **S3, the protocol as the service.** One socket per kind per party.
  - *Forbids:* two services of one kind on one party.
- **S4, a typed `(Service l)` over `Bytes`.**
  - *Costs:* a data under `lib/protocol/shrednet/` takes a `CryptoForm`
    (E341 SPEC `:30-31`) and a constant for a value no upgrade row changes.
  - *Forbids:* a key's bytes at the service seat, which `socket-of`'s typed
    party seat already prevents: its one `Bytes` seat is the service.

### Fork O: a field the viewer does not hold

- **O1, a sum per field, `sf-held` holding the part or `sf-opaque`.** One
  generic `(SkeletonField l X)`.
  - *Costs:* one data with two arms.
  - *Forbids:* a skeleton whose shape depends on who holds it.
- **O2, `(Maybe X)`.** Prints `none`, which across the arc is a refusal or an
  absence (`SN42`, `docs/arcs/shrednet-arc.md:210`). A part present and not
  held would read as a connection without that part, against *"Every
  connection has the same fields"*; and `pretty.chiral`'s one printer
  (`:12-15`) prints the constructor, so the row's *"prints as opaque"* needs a
  constructor named for it.
- **O3, one record per audience,** `SN12`'s pattern. Against the author's
  *"skeleton staying the same always"* (`records/author-calls.md:785`).

### Fork C: the peer credential

- **C1, an end carries the credential.** Held when the route is one step over
  a unix stream.
  - *Costs:* a field only some connections have; a tether has none
    (`docs/arcs/shrednet-arc.md:211`), and on a route of more than one step
    the credential names the first hop's process, never the destination's.
  - *Forbids:* nothing; it breaks *"configuration filling them and never
    adding one"*.
- **C2, no skeleton field.** The credential is a fact of the link across which
  `sock-peer-cred` read it.
- **C3, the credential as the end's insecure key,** the party `party-of` over
  the pid and uid, which `docs/arcs/shrednet-arc.md:211` reads as *"the local
  party fact `SN23`'s insecure identity can carry on one machine"*. Refused:
  `SN43` asks for the carrier *"beside the party's mark"* and keeps the mark
  the identity (`docs/arcs/parts/shrednet-SN43.md:269`), and `:793` (a), as
  the arc writes it, makes the insecure key *"self-asserted bytes the party
  chooses"* (`docs/arcs/shrednet-arc.md:184`), which a kernel-read credential
  is not.

### Fork P: the printed form

- **P-a, a `Term` per part, printed by `pp-term-doc`.** A digest prints as 48
  lowercase hex characters in a string literal, since `Term` has no `Bytes`
  literal. The text reads back by `read-all-forms` to the same tree (P3).
  - *Costs:* one module of term builders; it imports `surface/syntax` and
    `surface/pretty`, which P4 measures crossing nothing.
  - *Forbids:* a second text form (`pretty.chiral:12-15`).
- **P-b, P-a plus a decoder from the text to a typed skeleton,** `E146`'s gate
  `parse(source(v)) ≡ v`.
  - *Costs:* a parser of text nobody trusted, [[banks/attack-position]]
    Shard 4, swept only for `dec-parcel` (`docs/banks/attack-position.md:105-108`).
    No row reads a told skeleton into a value.
- **P-c, a format of its own.** Refused by the one-printer rule.

## 5. The call

- **Chosen: K1, S1, O1, C2, P-a.** K1 is the one shape where each fact is held
  once and the told form exists: a linear handle cannot be told, and K2 and K3
  each hold the route twice or hold a second record of the same fields. S1 is
  `SN39`'s length-delimited service with the least type. O1 is the row's
  *"prints as opaque"* and the author's fixed skeleton. C2 follows from the
  row's rule that configuration never adds a field. P-a is the row's printed
  form, measured; P-b has no consumer and an unswept position.

### The face

In `lib/protocol/shrednet/mark.chiral` (`E385`'s module, added to here per
`SN16` Shape S1):

```
; a socket is the mark of (party, service): the party's 24 B name, the
; service's byte count as 8 B little-endian, then the service's bytes
(def socket-of (-> (0 k CryptoForm) (Party k) Bytes (Socket socket-crypto-form))
  (lam (k p v)
    (socket (mark-make socket-crypto-form
      (bcat (mark-digest-bytes k (mark-digest-get k (party-mark k p)))
            (bcat (mark-digest-word (blen v)) v))))))
(def mark-alg-word   (-> (0 l CryptoForm) (Mark l) Str) …)   ; "fnv1a-64"
(def mark-chunk-word (-> (0 l CryptoForm) (Mark l) Str) …)   ; "ch-whole"
```

In `lib/protocol/shrednet/skeleton.chiral`, `(cat A)`, crossing nothing:

```
(data Protocol ((l CryptoForm)) (pr-stream) (pr-tether) (pr-pool-bus))
(data SkeletonField ((l CryptoForm) (X (type 0))) (sf-held (v X)) (sf-opaque))
(data ConnectionSkeleton ((l CryptoForm) (k CryptoForm) (s CryptoForm))
  (connection-skeleton
    (client      (SkeletonField l (Party k)))
    (destination (SkeletonField l (Party k)))
    (socket      (SkeletonField l (Socket s)))
    (route       (SkeletonField l (Route I64)))
    (protocol    (SkeletonField l (Protocol l)))))
```

with one reader per field answering its `SkeletonField`. In
`lib/protocol/shrednet/skeleton-print.chiral`, `(cat A)`: `mark-term`,
`party-term`, `socket-term`, `route-term`, `protocol-term`,
`skeleton-field-term` (generic in the part, taking the part's term builder),
`connection-skeleton-term`, each answering a `Term`, and
`connection-skeleton-text`, `pp-term-doc` then `doc->str`. The hex digits come
from a closed case over 0 to 15, no `bslice` and no `str-sub`
(`records/bounds-census.md`).

In `E357`'s `hop-table.chiral`, by the revisit: `Connection ((l CryptoForm)
(k CryptoForm) (s CryptoForm) (n I64) (h I64))` gains `(client (SkeletonField
l (Party k))) (destination (SkeletonField l (Party k))) (socket (SkeletonField
l (Socket s))) (protocol (Protocol l))` before its token; `connection-open`
takes the client and the destination each as `(SkeletonField l (Party k))` and
the service as `(Maybe Bytes)`, sets `socket` to `(sf-held (socket-of k d v))`
when the destination is `(sf-held d)` and the service `(some v)`, and to
`sf-opaque` otherwise, so its result's `s` is `socket-crypto-form`,
`socket-of`'s codomain; it sets `protocol` from the first link's arm
(`nl-stream` to `pr-stream`, `nl-tether` to `pr-tether`, `nl-bus` to
`pr-pool-bus`). `E391`'s asker and holder and `E379`'s subject pass
`sf-opaque`, `sf-opaque` and `none` where they name no party.
`connection-skeleton-of`, generic in `l k s` with `(w n) (w h)`, takes
`(1 c (Connection l k s n h))` and answers
`(connection-skeleton-read (skeleton (ConnectionSkeleton l k s)) (1 c …))`,
the ends and the socket as the connection holds them, the route
`(sf-held (route-of link onward))` and the protocol `sf-held`.

### Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How the record relates to `E357`'s connection | RESOLVED: K1. The connection holds every part once, its ends and socket held or opaque as the opener knows them; `ConnectionSkeleton` is its unrestricted told form, read by `connection-skeleton-of` | the token is linear (E357 SPEC `:190`), so the connection cannot be told; `SN7` decision 26 reads link and onward as the route (`shrednet-SN7.md:395`), so a second route would duplicate `E357`; P2 measures the form. The ends are held or opaque in the connection because `E391` opens connections that name no party (`shrednet-SN17.md:272-274`, `:281-282`) and the destination's view names no asker (`shrednet-SN12.md:248`); a connection requiring both ends would refuse every one of them, and a skeleton carrying the opacity beside a fully held connection would be K3. The edit lands as a revisit of `shrednet/SN7` and `E357`'s SPEC with this design the trigger, run by the session before `E357` builds |
| 2 | The service's type | RESOLVED: S1, `Bytes` the destination chooses, length-delimited by an 8 B little-endian count, no bound, the empty service a socket of its own | `records/author-calls.md:793`; `shrednet-SN39.md:285`; goal condition 3, *"no global namespace and no authority"* (`docs/goals/own-web.md:43`); FD-118's SDSI local name under a key (RFC2693:632). The count is `mark-digest-word`, the mark's own little-endian word (E385 SPEC `:209`). No kind label enters the digest (`shrednet-SN39.md:283`, question 9). **Limit, named:** a party whose key bytes are a socket's preimage (24 B name, count, service) has that socket's digest and size; the types keep the two apart, and no way is keyed by a socket (`shrednet-SN18.md:370`), so the equal digest never meets the party's |
| 3 | Where `socket-of` lives and its type | RESOLVED: `mark.chiral`, `(-> (0 k CryptoForm) (Party k) Bytes (Socket socket-crypto-form))` | `SN16` Shape S1 (`shrednet-SN16.md:289-296`); `enforcement/N54` keeps a data's constructors in its producing module (`shrednet-SN1.md:257`); a socket's security is its own mark's, so its index is the socket constant whatever the party's (`shrednet-SN39.md` question 10, `:284`) |
| 4 | Who makes a connection's socket | RESOLVED: `connection-open`, from the destination and the service, so a connection's socket is its destination's by construction; held only when both are, `sf-opaque` otherwise | *"a socket is the destination's address"* (`docs/arcs/shrednet-arc.md:208`); a socket is a digest, so nothing can check it against a destination afterwards |
| 5 | The protocol value (`SN14` question 11) | RESOLVED: `Protocol`, one arm per kind, `pr-stream`, `pr-tether`, `pr-pool-bus`, set by `connection-open` from the first link's arm | `SN13` decisions 2 and 12 (`shrednet-SN13.md:363`, `:373`): `connection-protocol` is a program's union, no connection's kind; `SN41` holds the spelling `Protocol` (`shrednet-SN41.md:229`). A new medium adds an arm here beside its link arm (`docs/arcs/shrednet-arc.md:175`). The field is a copy of the first link's arm, written once at open: the table holds the link's medium while the link lives, and the connection outlives it, since `connection-put` answers `connection-gone` on an absent link (E357 SPEC `:196`); link ids never repeat (`next-link` only rises, E357 SPEC `:471`, `:474`), so the copy cannot name another link's medium. Reading the arm from the table instead would make the told form need the linear table and lose the protocol at a link's close |
| 6 | A field the viewer does not hold | RESOLVED: O1, `SkeletonField` with `sf-held` and `sf-opaque`, every field of every skeleton | the row, *"a field it does not hold prints as opaque"*; `records/author-calls.md:785`. An opener's skeleton holds the route and the protocol, and the ends and socket it passed held; `E391`'s connections hold their far end and socket `sf-opaque`. The rows that build other partial knowledge fill `sf-opaque` the same way: a destination learning a connection from what it hears (decision 10), and a hop under `SN31` (`docs/arcs/shrednet-arc.md:199`) |
| 7 | Who carries a peer credential into a connection (`SN43` question 11) | RESOLVED: no skeleton field. Its carrier is the row that gates on it, DEFERRED(`shrednet/SN27`) | the credential names the process across one unix link: the destination's only on a one-step stream route, the first hop's otherwise, and a tether has none (`docs/arcs/shrednet-arc.md:211`); a field some connections lack breaks *"configuration filling them and never adding one"* (`:208`); the end is the party's mark (`records/author-calls.md:793`). A rule gating a value on a local uid is reachability, `SN27`'s (`docs/arcs/shrednet-arc.md:195`) |
| 8 | Whether the typed socket replaces a stream link's pathname (`SN14` question 9) | RESOLVED: no. The pathname is the kernel's address of an adjacent node's listener; the socket names a service at the destination and opens no link | the socket is no way's key (`shrednet-SN18.md:370`); a link joins adjacent nodes, and a route of more than one step ends elsewhere; the kernel's names stay at the crossing (`shrednet-SN41.md:225`). `SN14` question 9's *"replaces it when it lands"* reads "stays" after this design, residue 2 |
| 9 | The printed form (`SN16` question 17) | RESOLVED: P-a, one `Term` per part in `skeleton-print.chiral`; a digest as 48 lowercase hex characters; no decoder | `pretty.chiral:12-15`; `syntax.chiral:34-35`; P3, P4. The printers sit in their own module so a connection program that never prints loads no surface module; `mark.chiral` answers its arm spellings, keeping E385's census (SPEC `:182-183`). A reader of a told skeleton is no row's; one that parses one sweeps Shard 4 first |
| 10 | How the destination learns the socket and the client | RESOLVED as a named limit: it does not; a destination's skeleton holds both `sf-opaque`. No row carries them; one is the session's to open (residue 5) | the frame has no field for either (`docs/arcs/shrednet-arc.md:178`), and the payload carries none: the destination's view holds *"no field naming the asker or its route"* (`shrednet-SN12.md:248`, `E358`), and `SN17`'s verbs, minted `E391`, keep it so (`shrednet-SN17.md:65`, `:300-301`). So a destination serving two services cannot tell which socket a connection was opened to. ⚑ *Said until the 2026-11-22 audit: DEFERRED(`shrednet/SN17`); `SN17` was designed and minted with no such field* |
| 11 | The indices | RESOLVED: `ConnectionSkeleton` takes the link part `l`, the party part `k` and the socket part `s`; `Protocol` and `SkeletonField` take `l`; the skeleton module owns no constant | `SN1` decision 6, one index per part (`shrednet-SN1.md:258`); a data field naming a constant fails in the data group (E357 SPEC `:79`, Q1a); the module produces no part at a fixed index, as `Connection` takes `node-link-crypto-form` from its caller (E357 SPEC `:90`) |
| 12 | The route's form in the skeleton | RESOLVED: `(Route I64)`, the form `connection-open` takes and `hop-route-links` answers | E357 SPEC `:195`; `shrednet-SN18.md:356-358`. The medium per step is lost, as it already is in the connection; the first step's kind is the protocol field |
| 13 | Names | RESOLVED | `ConnectionSkeleton`, `connection-skeleton`, `connection-skeleton-of`, `ConnectionSkeletonR`, `connection-skeleton-read`, `Protocol`, `pr-stream`, `pr-tether`, `pr-pool-bus`, `SkeletonField`, `sf-held`, `sf-opaque`, `socket-of`, `mark-alg-word`, `mark-chunk-word`, `mark-term`, `party-term`, `socket-term`, `route-term`, `protocol-term`, `skeleton-field-term`, `connection-skeleton-term`, `connection-skeleton-text`, modules `skeleton` and `skeleton-print`: each `git grep -w` free over tracked `.chiral`, `.prog`, `.port`, `.sh`, `.profile` and `.manifest` files at `68888a50`; none holds a reserved component word or equals a reserved bare word (`shrednet-SN41.md:270`). "Skeleton" is the author's word (`records/author-calls.md:785`); client, destination, socket, route and protocol are the settled parts (`shrednet-SN41.md:224-231`); the arms take a short prefix of their type. No part is coined (`:798`): `SkeletonField` names a field's presence, no part of a network. The field binders make no global, and `socket` loads beside `E385`'s constructor (P1) |
| 14 | Build order | RESOLVED: `E341`, `E342`, `scriba/S16`, `E385`; this element; then `E357`, revised | `connection-open` calls `socket-of` and names `Protocol`, so the revised `E357` imports this element's module, and this element imports nothing of `E357`'s |

No question is left for the author.

### The position

The row builds (`socket-of` concatenates bytes) and formats (the printer).
[[banks/attack-position]] Shard 1 is swept (`docs/banks/attack-position.md:60`),
Shard 2 conforms by construction (`:90-95`), and Shard 3's terminal table is
swept (`:175-190`); the printed text read by a terminal is that position.
Nothing here parses: Shard 4 is not reached.

| class | shard, CWE | held by |
|---|---|---|
| size by wrapping arithmetic; a length taken from input | 1; 680, 190, 130 | construction: `socket-of` concatenates a 24 B name, an 8 B count taken from `blen` and the service; no length is supplied and no cell is sized |
| unbounded or quadratic building | 1; 407 | construction: two `bcat` calls of fixed shape per socket, no growing builder |
| directives read from a run-time string | 2; 134 | construction: `Doc` algebra, as Shard 2 records |
| a control sequence, an answer-back, OSC 52 or OSC 8 in printed text | 3; 150 | construction: every printed byte is a constructor spelling fixed in the module, a decimal from `i64->str`, a lowercase hex digit, a parenthesis, a quote, a space or `Doc`'s newline. No key byte and no service byte is printed: both are hashed into marks |
| forged lines | 3; 117 | construction: no field holds a newline; newlines come from `Doc`'s layout alone |
| a fake prompt from stripped escapes; bidi controls and homoglyphs | 3; 150 | construction: ASCII only; nothing is stripped |
| an echoed literal of unbounded length | 3; 400 | construction: five fields, each mark 48 hex characters and two integers, a route of at most `h` steps through `connection-open`. Limit, named: a skeleton built by the open constructor can carry a longer route until `enforcement/N54` keeps the constructor |
| a source name spelling a printer marker | 3; 150 | construction: no name from the source is printed, only this module's constructors |
| write or read past either end, a byte nobody wrote, the handle after the seal, the sealed bytes retyped, a size pass and fill that disagree, an exact length sealed short, a builder appended into itself | 1; 787, 125, 908, 416, 843 | construction: no `Bbuf`, cursor or cell; `socket-of` and the hex digits build by `bcat` over immutable `Bytes` |
| a value truncated into a byte | 1; 197 | construction: the count goes through `E385`'s `mark-digest-word`, whose two words are masked and shifted (E385 SPEC `:209-210`); `blen` is never negative |
| secret bytes left behind, or output length or timing that reveals one; a NUL split at a crossing; a failed allocation | 1; 226, 203, 170, 789 | construction: nothing hashed or printed is secret in the insecure build (the key enters only as its party's mark, and a service is a public name), and nothing crosses; a failed allocation traps as every `bcat` does |
| a linear handle dropped through a `(_ …)` arm | 1; 404 | type, owned by `checker-core/CK32`: `connection-skeleton-of` cases the connection with every field named and hands it back in `ConnectionSkeletonR` |

No class lacks an answer. No class is new to [[bug-classes]].

## 6. The mint packet

- **Elements:** one. The record, its fields' types, `socket-of` and the
  printers constrain each other: the record's socket field is `socket-of`'s
  type, and each printer is one per field. The connection's four new fields,
  `connection-open`'s arguments and `connection-skeleton-of` are `E357`'s by
  its SPEC's revisit, residue 1.
- **Band:** `UNASSIGNED`. The arc holds no band
  ([[decisions/decision-lane-split]]).
- **Catalog row:**
  `| E<NN> | **The connection skeleton: one unrestricted record of every established part of a connection, each field held or opaque, the socket the mark of (party, service), and one printed form per part.** lib/protocol/shrednet/skeleton.chiral, CryptoForm first per E341: (Protocol l) with pr-stream, pr-tether, pr-pool-bus; (SkeletonField l X) with sf-held and sf-opaque; (ConnectionSkeleton l k s) with client and destination (Party k), socket (Socket s), route (Route I64) and protocol (Protocol l), each a SkeletonField, and one reader per field. In lib/protocol/shrednet/mark.chiral: socket-of, the mark of the party's 24 B name, the service's byte count as 8 B little-endian and the service's bytes, the service a Bytes the destination chooses; mark-alg-word and mark-chunk-word. lib/protocol/shrednet/skeleton-print.chiral: a Term per part (mark-term, party-term, socket-term, route-term, protocol-term, skeleton-field-term, connection-skeleton-term), printed by surface/pretty's pp-term-doc, a digest as 48 lowercase hex characters, the text reading back by surface/sexp to the same tree; no decoder. E357's connection gains client, destination and socket, each a SkeletonField the opener fills, protocol, and the reader connection-skeleton-of by its SPEC's revisit | law | none pinned; RFC 9293's socket pair and Tor's onion-service virtual port owed research | internal | requirement 1 of the shrednet arc and records/author-calls.md:785 (every established part looked at, the skeleton the same always); :793 (a), the socket the mark of (party, service); shrednet/SN39 question 11 fixed the socket's shape; FD-118 pins the self-certifying name and SDSI's local name under a key | SH |`
- **Ledger row:**
  `| E<NN> | skeleton | design | the connection skeleton: Protocol (pr-stream, pr-tether, pr-pool-bus), SkeletonField (sf-held, sf-opaque), ConnectionSkeleton and its field readers in lib/protocol/shrednet/skeleton.chiral; socket-of, mark-alg-word, mark-chunk-word added to lib/protocol/shrednet/mark.chiral; mark-term, party-term, socket-term, route-term, protocol-term, skeleton-field-term, connection-skeleton-term, connection-skeleton-text in lib/protocol/shrednet/skeleton-print.chiral; the judge prog/gate-skeleton.chiral and front end tools/test/skeleton.sh; rows S1 to S4, K1, K2, T1 to T4, A1; run mutants M1 to M4 | shrednet/SN40, E341, E342, E385, scriba/S16, E357, E358, E379, E391, shrednet/SN27, shrednet/SN31, enforcement/N54 | SH |`
- **Gate rows, for the SPEC to fix:** S1, equal party and service give one
  socket, a differing service or party another; S2, one golden socket digest
  for a fixed key and service, little-endian; S3, the services `""` and
  `"\0"`, and `"ab"` against `"a"` under parties chosen so the bytes would
  otherwise run together, each two sockets; S4, the socket mark's size is 32
  plus the service's count. K1, a party at the socket field and a socket at
  the client field, each `load: type mismatch`, each with an accept twin
  (P2b); K2, a `Connection`'s parts at another index refused. T1, every
  skeleton's text reads back by `read-all-forms` to its `Term`'s tree (P3);
  T2, a field `sf-opaque` prints `sf-opaque`; T3, two skeletons differing in
  one field print differently, per field; T4, the hex of every byte value
  0 to 255. A1, the three modules under an empty port set, with the
  `protocol/render` twin refused (P4). Mutants: M1 drops the count from
  `socket-of` (S3 red); M2 swaps the hex nibbles (S2, T4 red); M3 prints a
  held field as opaque (T2, T3 red); M4 swaps two `Protocol` arms in
  `protocol-term` (T3 red). `connection-skeleton-of`'s rows (the route equals
  link and onward, the protocol the first link's arm, the socket `socket-of`
  of destination and service, an opaque destination or an absent service
  giving an opaque socket, an opaque end read back opaque) join `E357`'s gate
  by its revisit.
- **Size:** about eight files and 480 lines. `skeleton.chiral` about 40 with
  header; `skeleton-print.chiral` about 90, on the probe's 75; `mark.chiral`
  12 added; `prog/gate-skeleton.chiral` about 170 and `tools/test/skeleton.sh`
  about 120, on `E385`'s judge and front end; fixtures under
  `tools/test/samples/` about 6 of 10 to 20 lines; one phase line in
  `tools/test/run-tests.sh`; one `MAP.md` line. The `E357` revision is about
  40 lines of its SPEC's face and one gate row group, and each
  `connection-open` call `E379` and `E391` write gains three arguments.
- **Residue for the session:**
  1. a revisit of `shrednet/SN7` and `E357`'s SPEC with this design the
     trigger: decision 1's four fields and two parameters, `connection-open`'s
     three arguments (two `SkeletonField` ends and a `(Maybe Bytes)` service),
     the socket held only from a held destination and a present service, its
     `s` at `socket-crypto-form`, and the protocol from the arm;
     `ConnectionOpenR`, `ConnectionPutR` and `ConnectionCloseR` gaining `k` and
     `s`; `connection-skeleton-of` and `ConnectionSkeletonR`; every gate row
     and fixture that opens a connection; this element in its step 0 and row
     T; `SN7` decision 26 and item 6 (`shrednet-SN7.md:395`, `:421-422`). The
     SPEC returns to draft and is re-audited;
  2. `SN14` question 9 (`shrednet-SN14.md:308`) and `E379`'s SPEC where it
     repeats it: the pathname stays (decision 8);
  3. `SN43` question 11 and `SN16` questions 11 and 17 are answered here
     (decisions 7, 3, 9), and `E385`'s SPEC non-goals (`:38-42`) point at this
     element once minted;
  4. two arc rows say "a profile's" for the form's choice
     (`docs/arcs/shrednet-arc.md:175`, `:213`);
  5. no row names a connection's socket and client to its destination
     (decision 10): a roster row for it is the session's to open, or the
     limit stands;
  6. `E379`'s SPEC (`:231`) and `E391`'s design (`shrednet-SN17.md:272-274`,
     `:281-282`) pass the new `connection-open` arguments, `sf-opaque` for an
     end they cannot name and `none` for the service, after residue 1 lands.
- **Related:** [[arcs/shrednet-arc]], `E341`, `E342`, `E350`, `E357`, `E358`,
  `E379`, `E381`, `E385`, `E386`, `E391`, `E181`, `scriba/S16`,
  `shrednet/SN27`, `shrednet/SN31`, `enforcement/N54`.

Every `E#` named here is already minted. Every roster row named exists:
`scriba/S16` at `docs/arcs/scriba-arc.md:124`, `shrednet/SN27` at
`docs/arcs/shrednet-arc.md:195`, `SN31` at `:199`, and `enforcement/N54` in
[[arcs/enforcement-arc]].

**Next:** `pipeline-audit` DESIGN on this artifact; the session runs residue 1
before `E357` builds.

## 7. The DESIGN audit, 2026-11-22

**PASS, 13 fixes, no FLAG.** Run at `f311bb68` on the bundle of
`pack.py shrednet/SN40 --audit design`. Not minted here: the session runs the
flip.

- **Citation truth.** Every `file:line` in §2 and §5 was read in place. FIX:
  the route data sits at `lib/prelude/route.chiral:21-22`. FIX: `next-link`
  only rising is E357 SPEC `:471`, `:474`; `:191` holds the table's fields.
  FIX: three §2 rows added for the claims the fixes below rest on (`SN12`
  decision 2, `E391`'s connections, `E379`'s subject).
- **Phantom feature.** None. `E357`'s SPEC, re-audited at `07bbc6fb`, holds
  link, source, onward and token and defers the connection's other parts
  and its printed form here (`:57-58`); no `Protocol`, `SkeletonField`, end or
  socket field occurs in it. `E385`'s SPEC lists `socket-of` and the printed
  form as non-goals for this row (`:38-42`) and its module comment names it
  (`:181`), so adding `socket-of` to `mark.chiral` builds what `E385` left
  here and revisits nothing of it; residue 3 only repoints the non-goals.
- **Shape honesty.** FIX: §4 counted four forks over five. FIX: Fork C gains
  C3, the credential as the end's insecure key, which `shrednet-arc.md:211`
  suggests and `SN43` question 11 and the `:793` row refuse. FIX, the
  substantive one: K1 as drafted put the ends and socket in the connection as
  plain `(Party k)` and `(Socket s)`, which made the destination and service
  required at `connection-open`. `E391` opens connections to whoever holds a
  mark and answers an asker it cannot name, and `E379`'s subject holds no
  party, so none of them could call it; and decision 6's destination-side
  `sf-opaque` had no source, since `connection-skeleton-of` answered every
  field held. The ends and socket are now `SkeletonField`s in the connection,
  filled by the opener, the socket held only from a held destination and a
  present service. Each fact is still stored once and the skeleton is still
  read from the connection, so K1 against K2 and K3 stands as drafted.
- **Decision discipline.** FIX: decision 10 deferred to `shrednet/SN17`,
  which was designed and minted `E391` with no field naming the asker, after
  `E358` kept the destination's view to the payload alone; it is now a named
  limit, and residue 5 hands the row question to the session. FIX: decision
  2 cites `SN39` question 9 (no kind label in the digest) and names the one
  consequence, a party whose key bytes are a socket's preimage sharing its
  digest, held apart by type and by `SN18` decision 3. FIX: decision 5
  answers why the protocol is copied into the connection when the table holds
  the link's arm. FIX: `connection-open`'s result fixes `s` at
  `socket-crypto-form`, `socket-of`'s codomain. The encoding, party name 24 B,
  count 8 B little-endian by `mark-digest-word`, then the service, follows
  `:793` (a) and `SN39` question 11; REACH-MODEL names no service. Decision 7
  defers the credential to `SN27`, an arc row.
- **Mint packet.** Band UNASSIGNED. FIX: the ledger row's dependencies and
  the related list name `E391` for `SN17`, and add `E358` and `E379`. FIX:
  residue 1 now sizes the `SN7`/`E357` revisit in full: the three result
  sums gaining `k` and `s`, every fixture that opens a connection, `SN7`
  decision 26 and item 6, the SPEC back to draft for a re-audit; residue 6
  carries the new arguments to `E379`'s and `E391`'s call sites.
- **Position sweep.** Shards 1 to 3 are carried class by class. FIX: Shard
  1's builder classes the draft left unanswered are held by construction (no
  builder exists), and its linear-handle class by `CK32`.
- **Prior art.** RFC 9293's socket pair and Tor's onion-service virtual port
  stay owed and unpinned; neither moves a call here, since `:793` (a) fixes
  the service inside the digest. They do not block the mint.
- **Tier.** FIX: K4's `.planning/REACH-MODEL.md:288` citation dropped;
  `records/author-calls.md:798` carries the same fact.
