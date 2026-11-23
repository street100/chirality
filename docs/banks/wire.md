---
node: banks/wire
layer: bank
tier: depth
indexes: [goals/own-web, goals/key-custody, goals/native-stack, arcs/crypto-primitives-arc, arcs/native-protocol-arc, arcs/transport-arc, definitions/category-bridge, definitions/joining-law, definitions/node-architecture, decisions/decision-brokers, modules/modules-broker]
related: [banks/custody, banks/ceremony, banks/port, banks/capability, banks/evidence-and-split, banks/effect-and-alarm, banks/render, banks/erasure, definitions/glossary, definitions/status-ledger, definitions/open-edges]
status: draft
updated: 2026-10-30
---

# Bank: wire

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** The monolith is the network stack a program
> inherits whole: TCP for bytes, TLS and a CA store for trust, a VPN or an onion
> network for privacy, an RPC framework or a message bus for meaning. Each of
> them carries a location model, a source address and a destination and a
> connection, and `.planning/REACH-MODEL.md:57-60` names the verb `connect` as
> the place that model gets imported. The recurring misfire is to reach for one
> of those pieces whole. Almost none of this bank is built: what runs is a
> plaintext HTTP/1.1 and SSE client to one model server over native sockets,
> gated by Phase 20, and a content-addressed APC codec. Every route, hop, parcel
> and envelope below is design. Build-state is authoritative from
> `records/conformance-map.md` and [[definitions/status-ledger]].
>
> **Marking.** A ruling is cited to its row in `records/author-calls.md`. A
> thing built is cited to code. A session reading the author has let stand
> without ruling carries **(S)**. Anything else is designed and names the file
> that designs it.

---

## 1. The concept in chirality

**The one-sentence truth.** The wire is how one instance gets a value from
another: a mark names the value, a route of dumb hops carries a fixed-size
opaque parcel, each hop opens one symmetric layer and learns only its next
link, and every public-key operation sits once per pairing or once per
ceremony, away from the forwarding path (`.planning/REACH-MODEL.md:29-44`,
`:504-513`).

**What the wire IS.**

- **Three verbs over a medium with two operations.** `ask M` goes out,
  `give M bytes` comes back, and the bytes are checked against the mark
  (`.planning/REACH-MODEL.md:35`). A medium puts a parcel out and hears parcels,
  and nothing else (`:136`). A fetch of an immutable value carries no handshake,
  session, identity or cipher, because the address is the proof (`:38-40`).
- **Category B.** The wire is untypeable substrate. A value entering A from it
  is verified and a value leaving A onto it is confined
  (`docs/definitions/category-bridge.md:40-58`), and
  `docs/decisions/decision-brokers.md:73` says it in four words: *"the wire is
  B"*.
- **A budget.** The author ruled the wire the second budget beside the 4 KB RAM
  floor, *"we dont take up shit for space on the wire"*
  (`records/author-calls.md:628`, on the stack's floor and budgets), so every
  field owes a byte count against `.planning/REACH-MODEL.md:616-650`.
- **Positional.** Every primitive carries its position on the path, and the
  position decides what it may be (`docs/arcs/crypto-primitives-arc.md:145-153`).

**What the wire IS NOT.**

- It is not TLS over TCP with a CA root. Integrity belongs to the address, and
  trusting a party is needed only when a mutable answer is asked for
  (`.planning/REACH-MODEL.md:54-55`).
- It holds no router role. Forwarding is a function any peer runs (`:280-282`).
- Its default holds no KEM handshake with a stranger. The author's focus is *"in
  person, secured routes"*, and the KEM stays only as the irreducible
  cold-contact case with no focus (`records/author-calls.md:627`, on whether the
  stranger seam assumes the published solves, and its refinement quoted at
  `docs/arcs/crypto-primitives-arc.md:626-629`).
- It is not IP. IP enters as a `Tether`, one edge between two adjacent hops,
  and no IP router is ever a hop on a route (`.planning/REACH-MODEL.md:148-160`).

**Core and the stranger seam.** The core is what every profile links: the
permutation, its modes, entropy, XOR and a pad, Poly1305, Shamir, the custody
interfaces, the rules and gates, and the signature
(`docs/arcs/crypto-primitives-arc.md:635-645`). The seam is what a profile links
problem by problem for contact with a party that shares nothing with it, or
only a weak human secret (`:631-633`, `:646-650`). New mathematics enters only
on the seam (`:664-670`). Shard 12 holds the seam, and every other shard is
core.

**How it is realized in code.** Four pieces, none of them the reach model's.
`http-request` at `lib/protocol/http.chiral:437` speaks plain HTTP/1.1 over the
socket caps declared at `lib/ports/sock.port:54-74`, and the file the AF_INET
connect lives in names its transport crypto as borrowed, *"WireGuard is the
transport crypto"* (`lib/protocol/inet.chiral:4`). `lib/protocol/apc.chiral`
frames a rendered tree with a content hash per node. `lib/crypto/` holds ChaCha20,
Poly1305 and their AEAD, Shamir over GF(256), and Keccak-p's public constants.
`Mark`, `Parcel`, `Bus`, `Way`, `route` and the verbs are absent
(`.planning/REACH-MODEL.md:745`). Two homonyms are unrelated: the `Mark` at
`prog/scriba/mark-region.chiral:20` is an editor's mark, and the `route-*` defs
at `prog/prapanca/chatter/router-test.prog:16-36` route chat intents. The file
`lib/protocol/wire.chiral` is the Wayland wire codec (`:1-5`), a port protocol's
data layer to a compositor.

---

## 2. The refraction: the shards, their homes, their build-state

### Shard 1 · position classes, and no public key per hop or per parcel · **BUILD (E215)**
- **What.** Five classes on the message path, each with what may sit there
  (`.planning/REACH-MODEL.md:507-513`):

  | position | how often | what may sit here |
  |---|---|---|
  | per pairing | once per relationship | public-key work: the PAKE, a KEM |
  | per ceremony | once per route, until rotation | public-key work |
  | per message creation | once per message | symmetric derivation, one per layer |
  | per hop | once per hop per message | one symmetric open |
  | per parcel | every parcel | one AEAD open |

  The rule has a proof behind it. A stateless hop, symmetric work per packet
  and per-packet unlinkability cannot all hold, because the sender would have
  to encrypt under a key only the hop can derive, which is public-key
  encryption (`:550-553`); ceremonial routes give up statelessness and bound
  the state by topology (`:560`, `:562-565`). Requirement 7 makes it checkable:
  each module declares its class, a gate shows the per-hop and per-parcel entry
  points reaching no public-key call, and each primitive's wire output is a
  stated number checked against the budget table
  (`docs/arcs/crypto-primitives-arc.md:145-153`). Two classes live outside the
  table: **off-path**, for a primitive whose consumers are install, boot and
  login (`:154-160`), and **per-open**, which E215 names as a position an
  entropy draw may sit at (`docs/elements/catalog.md:664`). Key-custody shape
  condition 4, A12, is observed by this same gate
  (`docs/goals/key-custody.md:125-130`).
- **Home.** `.planning/REACH-MODEL.md` §11 for the table, crypto-primitives
  requirement 7 for the gate, E215 for where a draw may happen.
- **Build-state.** Not built. No module under `lib/crypto/` declares a
  position: a grep of `lib/crypto/*.chiral` and `tools/test/*.sh` for
  `per-hop`, `off-path` and `position class` returned nothing on 2026-10-30. The
  built AEAD carries no position and `aead-seal` is a pure `->` def any caller
  reaches (`lib/crypto/poly1305.chiral:217`). E215 is *Not built*
  (`docs/elements/catalog.md:664`). The table itself holds no off-path, per-open
  or layer-in-storage row, which the arc reports and leaves to the reach model
  (`docs/arcs/crypto-primitives-arc.md:809-814`).

### Shard 2 · routes: ceremonial, the splice, ephemeral half-routes · **DECISION**
- **What.** One channel authenticates and a different channel carries
  (`.planning/REACH-MODEL.md:197`). Three layers (`:199-203`):

  | layer | route | who uses it | state, and where |
  |---|---|---|---|
  | introduction | ceremonial, published, long-lived | everyone | per route at each hop, bounded by topology |
  | rendezvous | one node acting as a splice | one connection | per live splice, at that node |
  | session | two ephemeral half-routes joined at the splice | one connection | per live connection, at the endpoints |

  A ceremonial route is established once and reused, so its anonymity set is
  everyone using it and heavy use improves the property (`:205-207`). A shared
  route shows a hop one undifferentiated stream (`:222-224`). The splice is
  built in four steps, the asker choosing the splice and the endpoint building
  its own half-route to it (`:235-240`), and the splice holds neither key and
  decrypts nothing (`:246`). Reachability has two positions, open and gated,
  and the gate sits at route formation and nowhere else: a gated `route` takes
  a `Grant`, and a party without one holds no function that yields hops
  (`:106-113`). A gated endpoint costs two half-routes at `H` each, six hops at
  an `H` of 3 (`:714-719`).
- **Home.** `.planning/REACH-MODEL.md` §6 and §4, the design own-web condition 3
  names (`docs/goals/own-web.md:43-45`). The reference class is the mix cascade
  against free routes, with Loopix between them (`.planning/REACH-MODEL.md:211-214`),
  and Tor's dumb splice (`:249-251`).
- **Build-state.** Nothing. Own-web condition 3 is unopened and holds no arc
  file (`docs/goals/own-web.md:43-44`). Forks R10, R20, R21 and R22 stand open
  (`.planning/REACH-MODEL.md:760`, `:770-772`), and route publication, proposal,
  rotation and splice choice sit unworked in §16 (`:802-810`).

### Shard 3 · the dumb hop · **DECISION**
- **What.** The author ruled that *"a hop learns nothing about what it
  carries"* (`.planning/REACH-MODEL.md:17`, on the hop). A hop runs two
  operations, open its own layer and send what is left on the link that layer
  named (`:280-282`). Four smartnesses are removed (`:318-325`):

  | smartness | how it is removed |
  |---|---|
  | choosing where to send | its layer names the link |
  | knowing the destination | the value it holds has no destination field |
  | knowing its position | the header is fixed length and padded |
  | knowing whether it is last | "next link L" and "this is yours" look alike from the hop |

  A `Surb` removes a fifth: the recipient replies on a return route the sender
  built (`:327-329`). One idiom recurs three times: a splice holds two link
  fields and no key field, a hop holds no destination field, and a router holds
  no payload field (`:253-256`). The one state a hop needs is a bounded replay
  cache with expiry (`:331-333`), and that is the only hop state an attacker
  can grow (`:663-665`). A hop holds one long-term local secret, one key per
  neighbour, one entry per route crossing it and the cache (`:599-600`).
- **Home.** `.planning/REACH-MODEL.md` §7, and §12's hop table at `:589-603`.
- **Build-state.** Nothing. The count per hop disagrees inside the design:
  §11 allows one symmetric open (`:512`), §12's hop table counts the open, a
  payload peel and a hash into the replay cache (`:593-596`), and requirement 7
  leaves which count the model means to the reach model
  (`docs/arcs/crypto-primitives-arc.md:161`).

### Shard 4 · the envelope and its audiences · **DECISION**
- **What.** One parcel, several audiences, each reading its own slice, with who
  may open what carried in the type (`.planning/REACH-MODEL.md:488-495`): the hop
  reads its next link and the length, the holder reads which value is wanted,
  the asker reads the value. A hop is handed a value with no field holding the
  payload, so opening it is unavailable (`:497-499`). A mark's four fields,
  `alg`, `digest`, `size` and `chunk`, are what an asker holds; what crosses
  the wire is separate, since a hop reading `size` and `chunk` is level four of
  the observer ladder (`:88-90`).
- **Home.** §10 of the reach model. Each slice costs one key derivation, and
  how many there are is R12 (`:762`); `crypto-primitives/K23`, the domain
  separator, is sized by the slices (`docs/arcs/crypto-primitives-arc.md:224`).
  Whether the type-level opening claim survives lowering is R13, the one fork
  about this compiler (`.planning/REACH-MODEL.md:763`).
- **Build-state.** Nothing. The domain separator is E207 and the key-and-context
  index that would carry "who may open" is E214, both *Not built*
  (`docs/elements/catalog.md:656`, `:663`).

### Shard 5 · the three defences, all or none · **DECISION**
- **What.** The observer ladder (`.planning/REACH-MODEL.md:424-430`):

  | level | what leaks | the defence |
  |---|---|---|
  | 1 | traffic exists | cover, supplied by discovery |
  | 2 | size, timing, rate | a cadence |
  | 3 | who talks to whom | sourceless parcels and destinationless hops |
  | 4 | which value is wanted | open research |
  | 5 | the value | encryption |

  Cover is summary sync: a holdings summary fetch is a fetch, always
  answerable, and real work (`:385-394`). The cadence is a constant rate, so
  the payload never touches timing, and because a schedule is a value and
  emission a total function of the schedule and the queue, *"this link leaks no
  timing"* is checkable (`:439-456`). Bitwise unlinkability takes four
  mechanisms, a key blinded per hop, wide-block payload encryption, a fixed
  payload size and constant header length (`:460-465`). The three hold together
  or buy nothing: bitwise unlinkability with a 5 ms forwarding delay and no
  cover is correlatable with a stopwatch (`:470-473`). Cover selection makes
  zero entropy draws (`:523`).
- **Home.** §8 and §9 of the reach model.
- **Build-state.** Nothing. The cover mix and the cadence's home are R7 and R8
  (`:757-758`). The standing cost is 20 KB/s per link at a 100 ms slot with a
  2048 B packet (`:449-452`), derived from the field set. Queue overflow, where
  the timing leak returns, is unworked (`:796`).

### Shard 6 · the wire budget per medium, and `H` · **DECISION**
- **What.** The budget table prices each field and who reads it
  (`.planning/REACH-MODEL.md:618-626`, `:860`), then four profiles (`:628-633`), re-measured at `E354`'s widths below; the field table and the grammar `E355` reads are at "Shard 6, the parcel budget tables" at the end:

  | profile | `H` | payload | header | total |
  |---|---|---|---|---|
  | pool, LAN segment | 8 | 2048 B | at the parcel budget tables | at the parcel budget tables |
  | tether | 8 | 1024 B | at the parcel budget tables | at the parcel budget tables |
  | radio, ceiling 500 B | 3 | 256 B | at the parcel budget tables | at the parcel budget tables |
  | ceremonial, rotating tag | 8 | 2048 B | ~384 B, no blinding element | ~2.4 KB |

  The radio row binds: a 500 B MTU cannot carry the LAN profile at any hop
  count, so `H` is a per-medium parameter (`:635-636`). The PQ wall is the
  blinding element at ~1.1 KB against 32 B classical, which takes the LAN
  header to ~1360 B and radio out of one frame, and the ceremonial row avoids
  it because its per-packet key comes from a route key and a nonce
  (`:638-641`). `H` does three jobs on one number, padding, standing overhead
  and DoS amplification (`:658-661`). Requirement 7 turns the table into a
  gate: a primitive whose stated output exceeds its field's line fails, and a
  field with no line has no budget until the reach model writes one
  (`docs/arcs/crypto-primitives-arc.md:161`).
- **Home.** The parcel budget tables at the end of this file, `E355`'s authority (`docs/arcs/parts/shrednet-SN11.md` decision 2); the pricing stays in `.planning/REACH-MODEL.md` §12, gated by crypto-primitives
  requirement 7 under `records/author-calls.md:628`.
- **Build-state.** The parcel budget check is `E355`, designed (`shrednet/SN11`); requirement 7's gate is `crypto-primitives/K77`, opened 2026-11-19. Every size is derived from the field set ⚑ *2026-11-22: `K77` minted as `E407`; its SPEC is `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md`.*
  or recalled, and §11's sizes carry the reach model's own VERIFY caveat
  (`.planning/REACH-MODEL.md:528-530`). The table holds no line for an erased
  field, a cache entry, a batch's tag or a plaintext size class
  (`docs/arcs/crypto-primitives-arc.md:811-813`). R9 and R18 are open
  (`.planning/REACH-MODEL.md:759`, `:768`).

### Shard 7 · the parcel's seals: two families, two assumptions · **BUILD (E244)**
- **What.** The site-to-family table is ruled (`records/author-calls.md:696`,
  on which sites carry a Poly1305 tag and which a duplex tag; the author
  delegated with *"you get it"* and the session took option (a)). The pair,
  ChaCha20-Poly1305, seals a parcel's payload end to end at 16 B, the one
  position the tree gives it. The duplex, E244, carries every 8-byte site,
  the per-hop check among them. So a parcel crosses under two independent
  assumptions, the duplex's 8-byte check per hop and the pair end to end. The
  tag-length rule is ruled at `records/author-calls.md:637`: 8 bytes only where
  an attacker gathering pieces can assemble nothing meaningful, 16 for anything
  that breaks that, and a short tag is always the keyed permutation's. Placing
  the per-hop check at 8 and the parcel's payload at 16 is the session's
  application at that row **(S)**. The reach model priced the per-hop MAC at
  16 B with 8 B as a lever (`.planning/REACH-MODEL.md:622`, `:646`), and the
  `K47` design notes that 64 bits sits off Keyak's published 128 and owes
  evidence (`docs/arcs/parts/crypto-primitives-K47.md:221-223`). On an
  unlinkable route the payload is a wide-block pass, `K26`, which is no AEAD
  and whose construction is open (`docs/arcs/crypto-primitives-arc.md:227`).
- **Home.** `crypto-primitives/K58` for the pair, `K19` and E244 for the
  duplex, `K27` and E212 for the length.
- **Build-state.** The pair is built and gated. `aead-seal` and `aead-open` are
  at `lib/crypto/poly1305.chiral:217` and `:245`, and a bad tag is the value
  `op-bad` (`:228`, returned on a failed tag at `:259`). `tools/test/crypto.sh:26-37` holds the RFC 8439 vector rows
  and a run mutant, and it runs as Phase 31 (`tools/test/run-tests.sh:376`).
  The seal takes its nonce from its caller (`lib/crypto/poly1305.chiral:217-218`),
  so nonce discipline is `K30`'s. The duplex is specced and audited
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md`, status
  `audited`) and *Not built* (`docs/elements/catalog.md:675`); the permutation
  under it is step 1 of 5, SEEDED (`docs/definitions/status-ledger.md:242`).
  Nothing in `lib/` or `prog/` outside the two crypto modules calls the pair,
  measured 2026-10-14 (`records/author-calls.md:696`).

### Shard 8 · signed and tagged: what travels · **BUILD (E217)**
- **What.** The canonical baseline is ruled: every answer carries a tag, every
  answer that travels is signed, and actions are signed under a careful scheme
  of their own (`records/author-calls.md:618`, on which verified responses are
  signed and which tagged). A tag never meets a requirement that names a
  signature, because a cached fact composes at the weaker rung (`:616`). Names
  and collision have separate carriers (`:638`, on whether a name's length
  carries the collision requirement): a name keyed at 16 B inside a domain and
  24 B at the seam rides every reference, and a 64 B commitment is held once
  per published value in the signed publication record. The author confirmed
  that reading: *"we only deal with 24 at the most constant seams?"*, answered
  yes. The commitment is SHAKE256 at a capacity of 512 (`:670`). A public site
  is a sequence of values one of which is signed, a thing to fetch
  (`.planning/REACH-MODEL.md:693-696`), and the signature never touches the
  fetch path (`:522`).
- **Home.** `crypto-primitives/K5` and E217 for the name, `K50` for the
  commitment (`docs/arcs/crypto-primitives-arc.md:848`), `K8` and `K9` for the
  signature, `K46` for its conversion to a tag at the receiver.
- **Build-state.** No name, commitment or signature is built. E217 is *Not
  built* (`docs/elements/catalog.md:666`). The precedent for the shape is
  `block-id`, FNV-1a-64, at `lib/protocol/apc.chiral:141`, too narrow for an
  address (`.planning/REACH-MODEL.md:92-96`). The signature's category and
  family are `unreviewed` (`records/author-calls.md:657`, `:658`).

### Shard 9 · the levers, `K44` to `K49`, and each security condition · **DECISION**
- **What.** The levers that keep the wire small, each held under a stated
  condition (`docs/arcs/crypto-primitives-arc.md:700-705`):

  | row | lever | security condition |
  |---|---|---|
  | `K44` | a keyed state precomputed once per key, each message running from the snapshot | the snapshot is key material, linear, in custody and shredded with its key; a fresh nonce follows it; it is indexed by key and context |
  | `K45` | the cache law: a cached fact is a tag over identity, verifier, epoch and use | a tag caches authenticity and leaves rightness behind, composes at the weaker rung, meets no signature requirement, dies with the epoch |
  | `K46` | signature to tag at the receiver: verified once at receipt, then tagged under the receiver's own key at 16 B | the tag carries the verification's rung; anything that travels on is signed again or carries its original signature |
  | `K47` | wire erasure by quantity 0: a field that is a total function of state both ends hold is dropped and re-derived | the re-derived value enters the tag as associated data, so a divergence fails the tag; nothing erased is lifted into code (`records/author-calls.md:118`); a field holding fresh entropy, a ciphertext or a tag has nothing to derive it from |
  | `K48` | plaintext minimization before the seal: a type-derived encoding, marks as a dictionary, generators named by mark, a shared predictor | the encoding and any generator or predictor ride in the domain separator; decoding is total and round-trips under its own laws; every content-variable lever passes `K49` |
  | `K49` | the compression fence | a compression context is typed by secrecy label, so attacker bytes never share one with a secret; a revealing length is padded to a typed class before the seal; compression over a secret is a named timing path |

  Requirement 7 is the one these levers serve, together with 4, 5 and 8
  (`docs/arcs/crypto-primitives-arc.md:707-710`). Size-class padding before the
  seal is rostered as `K70` (`:820`).
- **Home.** `docs/arcs/crypto-primitives-arc.md` §Roster, rows added 2026-10-03,
  the floor, the wire and the levers, and the three designs at
  `docs/arcs/parts/crypto-primitives-K47.md`, `-K48.md` and `-K49.md`.
- **Build-state.** All six are `unminted`. `K47`, `K48` and `K49` are designed
  and `blocked` on author questions registered `unreviewed` at
  `records/author-calls.md:676` to `:681`. Every saving is `unmeasured`: the
  one crypto kernel measured on the shipping binary is ChaCha20 at 12.9 to
  14.0 MB/s, and every ops-per-byte figure rests on a `k ≈ 9` never measured
  (`docs/arcs/crypto-primitives-arc.md:692-696`).

### Shard 10 · key entry: PAKE, a short authentication string, the in-person seed · **BUILD (E215)**
- **What.** A short human secret cannot be the key and can authenticate the
  exchange that produces it, since the construction leaves an attacker one
  online guess (`.planning/REACH-MODEL.md:263-267`). The reach model names
  SPAKE2, a ZRTP-style short authentication string, and a short secret
  authenticating a PQ KEM (`:269-273`), and a route ceremony is a pairing whose
  output is a routing key, so one primitive serves both (`:275-276`). The
  author's refinement at `records/author-calls.md:627` rules the focus *"in
  person, secured routes"* and *"We need pake"*, a row in its own right. The
  canonical pairing is a ceremony with a trusted device and a full-length seed,
  which leaves no short secret to guess (`docs/arcs/crypto-primitives-arc.md:213`).
  An in-person pairing spends 0 B on air and leaves no sign on air that it
  happened (`docs/arcs/parts/crypto-primitives-K47.md:256`). Key-custody's
  A12 states the outcome: the wire carries only what symmetric keys
  established in person protect (`docs/goals/key-custody.md:125-127`).
- **Home.** `crypto-primitives/K12` for the PAKE, `K40` and `K41` for keys
  through relationships, `K11` for the combiner, E215 for the draw a seed
  needs.
- **Build-state.** Nothing. `K12` is designed and `unminted`
  (`docs/arcs/crypto-primitives-arc.md:213`). Whether pairing by a human secret
  runs a PAKE, a compared string or both is `unreviewed`
  (`records/author-calls.md:666`), and so is what the combiner binds (`:659`).
  The in-person ceremony holds no row in either arc
  (`docs/arcs/crypto-primitives-arc.md:612-615`). No entropy crossing exists:
  `native-protocol/N2` reads *"not started"* (`docs/arcs/native-protocol-arc.md:61`)
  and E215 is *Not built* (`docs/elements/catalog.md:664`).

### Shard 11 · Adhikara on the wire, and zero trust · **DECISION (E61)**
- **What.** Adhikara is the capability-type discipline lowered onto a B channel.
  Its upper face is the type operations, a closed enumerable message space, and
  below it the lowering connector checks that translation preserves or reduces
  rights; confidentiality and integrity come from the bridge
  (`docs/decisions/decision-brokers.md:67-73`). The zero-trust completion is
  settled there: no foreign agreement is ever load-bearing for safety,
  exactly-once and no-forge are local accounting at the authority's home
  membrane, a comms failure costs progress only, and hostile revocation is
  stop-deriving with the peer never consulted (`:73-78`). A capability is the
  yes a typed key match returns and names no holder, so across the wire a match
  is proved without revealing the key (`records/author-calls.md:620`, on whether
  a token names its holder). The gate at route formation carries it, and
  anonymity survives because a `Grant` proves permission and never identity
  (`.planning/REACH-MODEL.md:115-117`).
- **Home.** [[decisions/decision-brokers]] and E61 for the protocol,
  `crypto-primitives/K31` for the proof across the wire, [[banks/port]] Shard 5
  for outbound confinement.
- **Build-state.** Docs only. E61 is *docs-only; correspondence unpinned*
  (`docs/elements/catalog.md:203`) and the map files it DECISION
  (`records/conformance-map.md:186`). `K31` is `open` with three candidates
  owing research (`docs/arcs/crypto-primitives-arc.md:232`). Outbound
  confinement has zero code ([[banks/port]] Shard 5). The one crossing that
  moves a capability between processes, `sock-send-fd`, is declared at
  `lib/ports/sock.port:68` and has no row in
  `lib/lowering/tal/crossing-wraps.chiral` (grepped 2026-10-30, rows at `:37-43`).

### Shard 12 · the stranger seam's problems · **DECISION**
- **What.** The seam is rostered as problems before any solve is assumed
  (`records/author-calls.md:627`). Five of them
  (`docs/arcs/crypto-primitives-arc.md:646-650`):

  | problem | rows | state of the call |
  |---|---|---|
  | a shared secret with a party that shares nothing | `K40` shares over disjoint routes, `K41` through an intermediary; `K7`, `K10` for cold contact, no focus; `K11` where two solves meet | the in-person seed holds no row |
  | a strong key from a weak human channel | `K12`, over the lattice KEM of `K7`, `K10`, `K25` | `:666` `unreviewed` |
  | a capability proved across the wire | `K31` | rounded out in full by the refinement, no residue left |
  | binding a published key to its name | `K42` | a signature where no other candidate holds |
  | the relay question | `K43`, and `K32` for open relays | `:665` `unreviewed` |

  The relay question sizes the seam. Paired relays give *"symmetric hop keys
  and no KEM on any route"*; open stranger relays make route setup cold contact
  and put a public-key element of about 1.1 KB in every hop's header
  (`docs/arcs/crypto-primitives-arc.md:566`). The direction toward paired
  relays is the session's reading of `:627` **(S)**
  (`records/author-calls.md:665`). Constant-size PQ onion headers have two
  published constructions, Outfox and KEM Sphinx, and a CSIDH variant that
  keeps re-blinding (`.planning/REACH-MODEL.md:535-546`); which one is R11
  (`:761`).
- **Home.** `docs/arcs/crypto-primitives-arc.md` §Core and stranger seam.
- **Build-state.** Nothing. Every seam row is `open` or designed and
  `unminted`. `K43`'s relay model has no tracked home, since the transport arc
  is a model call and the native-protocol arc names no relay
  (`docs/arcs/crypto-primitives-arc.md:616-619`).

### Shard 13 · what is built: the transport path and the APC framing · **CONFORMS (E65, E130, E131, E112)**
- **What.** A plaintext HTTP/1.1 client and an SSE reader to one model server
  over native AF_INET sockets, and a printable codec that frames a rendered tree.
- **Home.** `lib/protocol/http.chiral`, `lib/protocol/inet.chiral`,
  `lib/ports/sock.port`, `lib/protocol/apc.chiral`.
- **Build-state.**
  - **The transport.** `http-request` is a chirality def at
    `lib/protocol/http.chiral:437` over `sock-connect-in`, `sock-send`,
    `sock-recv` and `sock-close`. `parse-url` accepts only `http://host:port/path`
    with a dotted-quad host (`:74-78`, `:101-126`); the path carries no seal.
    `chat-open` is at `lib/protocol/http.chiral:773`, `chat-read` at `:680` and `chat-close` at `:695`.
    The client crossings are lowered (`lib/lowering/tal/crossing-wraps.chiral:37-43`).
    The server half is declared and unlowered: `sock-listen` and `sock-accept`
    sit at `lib/ports/sock.port:64-65` with no crossing row, and no `bind`
    extern exists (`docs/elements/catalog.md:144`).
  - **The gate.** Phase 20 is `tools/test/transport.sh`, registered at
    `tools/test/run-tests.sh:326`. Three assertions are hermetic and
    hard-gated (`tools/test/transport.sh:164-171`): the SSE framing golden over
    fixed bytes, `http-request` against `127.0.0.1:1` yielding status `-1` and
    exit 42, and a socketpair-fed `chat-read` loop. Two are endpoint-bound
    (`:181-185`), a GET of `/v1/models` asserting exit 42 for status 200 with a
    non-empty body and a streaming chat asserting exit 0 and non-empty stdout,
    and both DEFER when the probe of `100.64.0.5:11434` fails (`:189-197`). The
    transport arc's four requirements hold (`docs/arcs/transport-arc.md:145-179`).
  - **The APC framing.** E112 at `lib/protocol/apc.chiral` encodes a
    `Rendering` into `ESC _ … ESC \`, pure `->` throughout (`:12-13`). Every
    addressable node carries `block-id`, an FNV-1a-64 content hash (`:141`),
    recomputed on decode, a mismatch returned as a `p-err` value (`:229`,
    `:246`). It runs under fixture roots only ([[banks/render]] Shard O, `docs/banks/render.md:130`).
  - **The crypto under none of it.** The pair is built (Shard 7), Shamir split,
    join and refresh are built as E220 and E221
    (`docs/definitions/status-ledger.md:206-207`), and nothing on the transport
    path calls any of it.

---

## 3. Cross-cuts: where a shard of the wire IS a shard of another concept

**C1 · Key material on the wire is custody's (Shards 7, 9, 10 ↔ [[banks/custody]]).**
`K44`'s precomputed state is key material, *"linear, held in custody and
shredded with its key"* (`docs/arcs/crypto-primitives-arc.md:700`), and the
author's ruling that layers wrap keys and never re-seal data
(`records/author-calls.md:628`) is the custody chain's rule seen from the wire.
The nonce counter splits the same way: a wire session takes a fresh epoch per
open with its counter in the register root, and a seal at rest takes a nonce
derived from its content (`records/author-calls.md:682`). The wire owns where
a key is spent; custody owns where it lives.

**C2 · A pairing and a route ceremony are ceremonies (Shards 2, 10 ↔ [[banks/ceremony]]).**
A route ceremony is a pairing whose output is a routing key
(`.planning/REACH-MODEL.md:275-276`), and both sit at the per-pairing and
per-ceremony positions, the only two where public-key work may run (`:509-510`).
The canonical pairing, in person with a trusted device and a full-length seed,
is the ceremony bank's subject and holds no row in either arc
(`docs/arcs/crypto-primitives-arc.md:612-615`).

**C3 · The medium is a port (Shards 1, 13 ↔ [[banks/port]]).**
A new medium is one `Way` arm and one `.port` (`.planning/REACH-MODEL.md:303-305`),
and the only crossings onto the wire today are the `Sock` caps. Port Shard 5,
outbound confinement, is the wire's confine half and has zero code. R4 asks
whether one instance holds two parcel sizes, and `pool.port` already makes two
sizes two types (`.planning/REACH-MODEL.md:754`).

**C4 · A grant at route formation is a held capability (Shard 11 ↔ [[banks/capability]]).**
The gated `route` takes a `Grant` (`.planning/REACH-MODEL.md:109`), and
capability Shard D holds delegation across a node boundary as fd-passing plus
Adhikara (`docs/banks/capability.md:205-215`). `:620` dissolves the holder, so
what crosses is a key match, which `K31` must prove without revealing the key.

**C5 · Integrity at the address is verify-inbound (Shards 4, 7, 8 ↔ [[banks/evidence-and-split]]).**
"Hash what came back against the mark you asked with" (`.planning/REACH-MODEL.md:54`)
is the bridge's inbound verify with the mark as the evidence. Shares over
disjoint routes (`K40`) are a split whose independence is route disjointness.
The two tag families crossing under two assumptions (`records/author-calls.md:696`)
are two legs failing independently, and a tag carrying its rung (`:616`) is the
tier ladder applied to a cached verification.

**C6 · A failed tag is an alarm, and a broken link costs progress only (Shards 7, 11 ↔ [[banks/effect-and-alarm]]).**
`aead-open` returns `op-bad` as a value on a failed tag (`lib/crypto/poly1305.chiral:259`),
which is the shape an alarm takes. In-doubt grants after a comms failure are
discharged by local expiry and re-key counter-effects
(`docs/decisions/decision-brokers.md:76-77`). A refusal with no name is the
silent arm the reach model flags in its own error vocabulary
(`.planning/REACH-MODEL.md:822-824`).

**C7 · `block-id` is the mark's precedent (Shards 8, 13 ↔ [[banks/render]]).**
The APC codec's per-node content hash is the one content address in the tree,
and the reach model takes its shape for `mark-of` and rejects its width
(`.planning/REACH-MODEL.md:92-96`). Render keeps the codec; the wire keeps the
mark.

**C8 · Wire erasure is quantity erasure applied to a message field (Shard 9 ↔ [[banks/erasure]]).**
`K47` drops a field that both ends can derive, which is erasure's row A, a
`q=0` binder with no runtime presence (`docs/banks/erasure.md:78`), carried
across the membrane. The tag is what keeps it honest: the re-derived value
enters as associated data.

---

## 4. Native → chirality translation: the cases, then the misfires

Each case names its position, its keys and seals, what each party learns, the
budget line and the build-state.

**Case 1 · an HTTP GET to the model server, today.**
`prog/samples/e130_http_get.prog` asks `GET /v1/models` of `100.64.0.5:11434`.
- *Position and seals.* None. Plain HTTP/1.1 over a connected AF_INET socket
  (`lib/protocol/http.chiral:437`); the only crypto is the mesh's WireGuard,
  outside the tree (`lib/protocol/inet.chiral:3-5`).
- *Who learns what.* Every hop on the mesh sees the request in the clear above
  WireGuard's tunnel, and the server sees a source address.
- *Budget.* No line. HTTP headers ride in full.
- *State.* Built, and asserted when the endpoint answers: exit 42 for status
  200 with a non-empty body (`tools/test/transport.sh:183-184`); deferred
  otherwise (`:189-197`). The hermetic negative control against `127.0.0.1:1`
  always runs (`:167-168`).

**Case 2 · a parcel across a ceremonial route.**
- *Position and seals.* The route key was set per ceremony. At creation the
  sender seals one layer per hop and the payload end to end; each hop opens its
  layer, the per-packet key derived from the route key and a nonce, so no
  blinding element is carried (`.planning/REACH-MODEL.md:640-641`).
- *Who learns what.* A hop learns its next link. A co-sender on the route
  learns that a packet went to the next hop, which that hop already knew
  (`:226-228`). An observer sees one undifferentiated stream (`:222-224`).
- *Budget.* The ceremonial row, ~384 B of header at `H` of 8 (`:633`); at `H`
  of 3 on radio, `K47`'s Shape C puts the header at 30 B against the radio
  row's ~134 B (`docs/arcs/parts/crypto-primitives-K47.md:237-240`).
- *State.* Designed. Nothing built.

**Case 3 · a splice to a gated endpoint.**
- *Position and seals.* The asker holds a `Grant` from out of band or a PAKE
  ceremony (`.planning/REACH-MODEL.md:716`). It sends an introduction over the
  ceremonial route, sealed to the endpoint under its grant; each side builds an
  ephemeral half-route to the splice (`:237-240`).
- *Who learns what.* A ceremonial hop learns that an introduction passed; the
  introduction point that someone introduced; the splice that two half-routes
  exist, holding neither key; each endpoint its own half (`:242-247`).
- *Budget.* Two half-routes at `H` each, one introduction, one handshake, one
  live splice; six hops at `H` of 3 (`:717-718`).
- *State.* Designed. The splice's failure modes are unworked (`:804-806`).

**Case 4 · one hop handling one packet.**
- *Position.* Per hop: one symmetric open of its slice (`.planning/REACH-MODEL.md:512`).
  On an unlinkable route also one payload peel and one hash into the replay
  cache (`:593-596`), and the arc leaves the count to the reach model
  (`docs/arcs/crypto-primitives-arc.md:161`).
- *Seals.* An 8 B duplex check per hop (`records/author-calls.md:696`), the
  payload left closed.
- *Who learns what.* Its next link and the length (`.planning/REACH-MODEL.md:493`).
  Never its position or whether it is last (`:323-325`).
- *Budget.* 1 to 2 B link id, key material per hop or 0 B where derived, the
  hop MAC; times `H` (`:620-623`).
- *State.* Designed.

**Case 5 · a reply through a SURB.**
- *Position and seals.* The sender builds the return route at creation, n
  symmetric seals, and the header doubles (`.planning/REACH-MODEL.md:580`). The
  recipient runs n symmetric operations on a route it did not build (`:614`).
- *Who learns what.* No hop remembers who sent what, and the recipient never
  learns whom it answers (`:327-329`, `:614`).
- *Budget.* One extra header per message wanting a reply (`:580`).
- *State.* Designed. Whether a reply retraces a path is unworked (`:809`).

**Case 6 · a grant presented across the wire.**
- *Position.* Per presentation. Where the verifier issued the grant, a MAC
  under its key proves possession (`records/author-calls.md:627`); the
  ENCRYPTION-MAP proposes 16 to 32 B **(S)** (`.planning/ENCRYPTION-MAP.md:80`).
- *Who learns what.* The verifier learns that a key matched and learns no
  holder (`records/author-calls.md:620`). A linkable MAC token lets the issuer
  link presentations, which `K31` must close
  (`docs/arcs/crypto-primitives-arc.md:232`).
- *Safety.* No foreign agreement is load-bearing: the authority's home
  membrane keeps exactly-once and no-forge
  (`docs/decisions/decision-brokers.md:73-76`).
- *State.* `K31` open, E61 docs-only (`docs/elements/catalog.md:203`).

**Case 7 · a publication fetched from a stranger, then re-fetched.**
- *Position and seals.* The asker asks by party mark (its key's mark, `records/author-calls.md:793`) for the party's signed pointer,
  checks the key's mark against the party mark and the signature against that key (SN-11), then fetches the index and content
  by mark (`.planning/REACH-MODEL.md:685-691`). The signature is checked once
  per fetch and converted to a 16 B tag under the receiver's own key (`K46`,
  `docs/arcs/crypto-primitives-arc.md:702`). The 64 B commitment is touched at
  this first taking and never again; every later reference carries the 24 B
  name (`records/author-calls.md:638`).
- *Who learns what.* The network learns that someone asked and learns nothing of who
  (`.planning/REACH-MODEL.md:687`). Any holder may answer, since the signature
  makes an untrusted holder as good as the party (`:693-695`).
- *Re-fetch.* Inside the pointer's expiry, zero network; expired and unchanged,
  one ask and one signature check; changed, only the marks that differ
  (`:700-704`).
- *State.* Designed. No name, commitment or signature is built; ask-by-party-mark is
  a fourth verb the model does not have, and freshness against rollback is
  unaddressed (`:723-729`).

**Case 8 · pairing two devices in person.**
- *Position.* Per pairing, off the air: entropy over a physical channel
  (`records/author-calls.md:627`).
- *Who learns what.* Nothing on air: 0 B and no sign that a pairing happened
  (`docs/arcs/parts/crypto-primitives-K47.md:256`). A PAKE on air would show
  that two radios paired and when (`:261-262`).
- *Budget.* None. Its output is a link key, each end's role and the counter at
  zero (`:251-252`).
- *State.* No row holds the ceremony (`docs/arcs/crypto-primitives-arc.md:612-615`).
  It is A12's precondition (`docs/goals/key-custody.md:125-127`).

**Case 9 · a radio link at a 500 B MTU.**
- *Position and seals.* The radio profile, `H` of 3, a 256 B payload carrying
  its own 16 B end-to-end tag inside it, an 8 B frame tag
  (`docs/arcs/parts/crypto-primitives-K47.md:217-224`).
- *Budget.* ~390 B in the reach model's pricing (`.planning/REACH-MODEL.md:632`);
  one hop at 266 B under `K47`'s Shape C, against 285 to 286 B as priced
  (`docs/arcs/parts/crypto-primitives-K47.md:228-235`). The LAN profile never
  fits (`.planning/REACH-MODEL.md:635-636`).
- *Open.* Shape C against Shape B is `records/author-calls.md:676`, and whether
  size classes on radio count bytes or packets is `:681`, both `unreviewed`.
- *State.* Designed. No radio medium exists in the tree.

**Case 10 · a verified answer traveling to another runtime.**
- *Seals.* On the device it carries a tag; once it travels it is signed
  (`records/author-calls.md:618`). The 8 B on-device tag between two pieces is
  the session's application of `:637` **(S)**
  (`.planning/ENCRYPTION-MAP.md:55`). The receiver verifies once and keeps a
  16 B tag (`K46`).
- *Position.* The signature runs per claim (`.planning/REACH-MODEL.md:522`), a
  frequency none of the five classes names (Shard 1).
- *Budget.* ~3.3 KB for a lattice signature (`:522`) or 7,856 B and up for a
  hash-based one (`records/author-calls.md:657`).
- *State.* Family and category `unreviewed` (`:657`, `:658`). Nothing built.

**Case 11 · a message compressed before sealing.**
- *Position.* At message creation, inside the domain, before the seal
  (`docs/arcs/crypto-primitives-arc.md:704`).
- *Conditions.* The compression context is typed by secrecy label so attacker
  bytes never share one with a secret, the revealing length is padded to a
  typed class, and the lever's name rides in the domain separator (`:704-705`).
  A size class leaks log2 of the class count in bits per packet
  (`.planning/REACH-MODEL.md:648`).
- *Who learns what.* An observer sees the padded class. Under CRIME's shape
  without the fence, the length would track the secret.
- *State.* `K48` and `K49` designed and `blocked`; whether the label carries an
  integrity part is `records/author-calls.md:680`, `unreviewed`.

**Case 12 · a replayed packet at a hop.**
- *Defence.* The hop keys its replay cache with one hash and refuses a seen tag
  (`.planning/REACH-MODEL.md:596`). Without the cache, replay traces a path by
  resending and watching (`:331-333`).
- *Cost.* The cache is the one hop state an attacker can grow, since tags are
  free to generate (`:663-665`). `K47`'s Shape C replaces it with a per-route
  window bounded by topology (`docs/arcs/parts/crypto-primitives-K47.md:244-246`),
  which is the open question at `records/author-calls.md:676`.
- *State.* Designed. The cache's bound is left open
  (`.planning/CRYPTO-COVERAGE.md:68`).

**Case 13 · a message whose nonce counter crossed a restart.**
- *Ruled direction.* A wire session takes a fresh 16 B epoch at every open,
  derives an epoch key at 24 rounds from the link key, and keeps the counter in
  RAM, so a restart or a rolled-back disk starts a new key
  (`records/author-calls.md:682`, on resting the counter across a restart;
  *"alright for now understandings are golden"*, provisional).
- *Cost.* 16 B on air per open and one draw from the entropy crossing (`:682`).
- *Residue.* A restored VM image repeats the epoch if the kernel has not
  reseeded, and whether the canonical profile refuses a VM without VM
  Generation ID is `:690`, `unreviewed`.
- *State.* No entropy crossing and no duplex are built (Shard 10, Shard 7).

**Case 14 · a parcel crossing an IP tether.**
- *Position.* A tether is one edge between two adjacent hops; the IP routers
  under it never appear in a route (`.planning/REACH-MODEL.md:155`).
- *Who learns what.* Content, which value and the destination stay hidden;
  link adjacency, membership and attribution are exposed to the IP
  infrastructure, and no cryptography fixes them (`:169-178`). Under a cadence
  the leak is a topology disclosure and carries no flow (`:180-184`).
- *State.* Designed. Per-hop ephemeral IP addressing was dropped by the author
  (`:778-785`).

### The misfires

- **"Just use TLS."** TLS answers *trust the bytes* with a root store, where
  the mark answers it by hashing what came back, and it answers *trust the
  party* on every fetch, where only a mutable answer needs a party
  (`.planning/REACH-MODEL.md:54-55`). TLS also connects, and `connect` brings
  location with it (`:57-60`).
- **"The router decides the route."** There is no router role
  (`:280`). The sender makes every decision and the hop has none left to make
  (`:586-587`), and a hop that chose would be the first of the four
  smartnesses (`:320`).
- **"Do a KEM with the stranger."** The KEM is the cold-contact case and no
  focus, since it *"cant provide anom on IP no matter what"*
  (`records/author-calls.md:627`). A KEM per hop is the ~1.1 KB PQ wall
  (`.planning/REACH-MODEL.md:624`), and a KEM per parcel is a public-key call at
  a position requirement 7 forbids (Shard 1).
- **"Compress then encrypt is always fine."** A length that follows a secret
  leaks it, which is CRIME's shape; compression runs inside `K49`'s fence, typed
  by secrecy label and padded to a class (`docs/arcs/crypto-primitives-arc.md:705`).
- **"A longer MAC is always safer."** Every byte is paid on every packet times
  `H`, and the ruled rule sizes a tag by whether gathered pieces assemble
  anything (`records/author-calls.md:637`). A short tag must be the keyed
  permutation's: a shortened polynomial tag lets gathered traffic turn one
  forgery into the tagging key (`:637`).

---

## 5. What is genuinely new or unbuilt: the honest residue

Open items, each left open.

1. **The signature's security category.** `records/author-calls.md:657`,
   `unreviewed`. The session recommends (b), per kind of site.
2. **The signature family, and whether a signer keeps state.**
   `records/author-calls.md:658`, `unreviewed`. It decides Case 10's budget.
3. **Paired relays or open strangers.** `records/author-calls.md:665`,
   `unreviewed`, no ruling before research `KS1`. The direction toward paired
   relays is a session reading **(S)**.
4. **The in-person pairing ceremony holds no row.** Neither arc rosters it
   (`docs/arcs/crypto-primitives-arc.md:612-615`), and `K47` defers it with no
   owner (`docs/arcs/parts/crypto-primitives-K47.md:323`).
5. **`K43`'s relay model has no tracked home**
   (`docs/arcs/crypto-primitives-arc.md:616-619`).
6. **W3, which value is wanted.** Private information retrieval is marked
   research (`.planning/REACH-MODEL.md:475-484`), a `limit` with nothing
   covering it (`.planning/CRYPTO-COVERAGE.md:67`).
7. **W7, exhaustion.** Amplification by hop count and unbounded holder storage
   are a `limit` (`.planning/CRYPTO-COVERAGE.md:71`; `.planning/REACH-MODEL.md:658-667`),
   and R19 asks what bounds storage (`:769`).
8. **The replay cache's bound.** Left open (`.planning/CRYPTO-COVERAGE.md:68`),
   with `K47`'s Shape C as a candidate behind `records/author-calls.md:676`.
9. **Every cost is unmeasured.** Requirement 7's per-layer and per-hop counts
   are structural estimates (`docs/arcs/crypto-primitives-arc.md:161`), and
   the twelve owed measurements are listed at `:737-761`.
10. **Own-web condition 3 is unopened** and holds no arc file
    (`docs/goals/own-web.md:43-45`), so no route, hop or envelope element can
    be minted.
11. **Requirement 7's gate is unbuilt, and the position table is short.** No
    module declares a class. Off-path (`docs/arcs/crypto-primitives-arc.md:154-160`)
    and per-open (`docs/elements/catalog.md:664`) live outside the table, and a
    signature per traveling answer runs per claim (`.planning/REACH-MODEL.md:522`),
    which no class names.
12. **The per-hop count.** §11 at `:512` and §12 at `:593-596` disagree, and
    requirement 7 hands the choice to the reach model.
13. **Pairing and combining.** PAKE against a compared string
    (`records/author-calls.md:666`) and what the combiner binds (`:659`), both
    `unreviewed`.
14. **The lever questions.** `records/author-calls.md:676` to `:681`, all
    `unreviewed`; the Motorist start tag on wire seals, `:738`; VM Generation
    ID, `:690`.
15. **Two goals still read a public-key handshake per link.** Native-stack
    condition 1 asks two processes to *"complete an authenticated key
    exchange"* (`docs/goals/native-stack.md:34-36`), and `native-protocol/N4`
    takes Noise as its reference class (`docs/arcs/native-protocol-arc.md:63`).
    The crypto arc reports that assumption as the one `:627` rosters as a
    problem (`docs/arcs/crypto-primitives-arc.md:607-611`), and whether `N10`
    closes into the crypto arc is an author call (`:40-44`).
16. **Freshness of a signed pointer.** Expiry bounds rollback and nothing closes
    it; R23 (`.planning/REACH-MODEL.md:727-729`, `:773`).
17. **Map and ledger rows read the transport stale.**
    `records/conformance-map.md:154` says *"CPython urllib shim underneath"*,
    `:160` files the orchestration self-host linkage *"Not built"*, and
    `docs/definitions/status-ledger.md:231` says *"What is absent is a gate"*.
    E130 made `http-request` a def (`lib/protocol/http.chiral:437`), E51 is
    BUILT (`docs/elements/catalog.md:149`), and Phase 20 gates the path
    (`tools/test/run-tests.sh:326`).

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[goals/own-web]]: condition 3 (reach, unopened) and condition 4 (the
  primitives) are this bank's two goal conditions.
- [[goals/key-custody]]: shape condition 4, A12, is Shard 1's gate and Shard 10's
  outcome.
- [[goals/native-stack]]: condition 1, wire; residue item 15.
- [[arcs/crypto-primitives-arc]]: requirement 7, §Core and stranger seam,
  `K44` to `K50` (Shards 1, 6 to 12).
- [[arcs/native-protocol-arc]]: `N2` the entropy crossing, `N3` and `N4` the
  transport rows, `N10` the PQ boundary.
- [[arcs/transport-arc]]: the built path and its Phase 20 gate (Shard 13).
- [[definitions/category-bridge]] and [[definitions/joining-law]]: verify
  inbound, confine outbound; the wire is B (§1, Shard 11).
- [[decisions/decision-brokers]]: Adhikara lowered onto a B channel and the
  zero-trust completion (Shard 11).
- [[definitions/node-architecture]]: *"Adhikara carries the capability over the
  wire"* (`docs/definitions/node-architecture.md:117-118`).
- [[modules/modules-broker]]: the adhikara section.
- [[definitions/status-ledger]]: the build rungs this bank mirrors.
- [[banks/custody]], [[banks/ceremony]], [[banks/port]], [[banks/capability]],
  [[banks/evidence-and-split]], [[banks/effect-and-alarm]], [[banks/render]],
  [[banks/erasure]]: §3.

### Shard 6, the parcel budget tables · **`E355`'s authority, 2026-11-19**
The field table is what a parcel admits, one row per budget line, each citing the line and ruling it takes its widths from; the reach model keeps the pricing. `E355` reads both tables on every run against the widths `parcel-field-width` states (`docs/arcs/parts/shrednet-SN11.md`).

| field | parcel field | admits | line |
|---|---|---|---|
| the parcel's pair | `pf-pair` | 4 B | `.planning/REACH-MODEL.md:860`; `records/author-calls.md:814`, option (b) |
| per-hop link id | `pf-link-id` | 1 to 2 B | `.planning/REACH-MODEL.md:620` |
| per-hop key material | `pf-key` | 16 to 32 B | `.planning/REACH-MODEL.md:621` |
| per-hop check | `pf-check` | 8 or 16 B | `.planning/REACH-MODEL.md:622`; 8 B by `records/author-calls.md:637`, `:696` |
| the above, times H | none (arithmetic, the profile table's header) | ×H | `.planning/REACH-MODEL.md:623` |
| the blinding element | none (`shrednet/SN31`) | 32 B | classical; `.planning/REACH-MODEL.md:624` |
| the payload | `pf-payload` | medium | `.planning/REACH-MODEL.md:625` |
| the end-to-end tag | `pf-tag` | 16 B | `.planning/REACH-MODEL.md:625`; `records/author-calls.md:637`, `:696` |
| a seam name | none (`E217`'s seam name, `crypto-primitives/K5`; inside the payload as the name field of `E385`'s mark record, `shrednet/SN16`, secure at `shrednet/SN32`) | 24 B | `.planning/REACH-MODEL.md:626`; `records/author-calls.md:638`; `E385`; `docs/arcs/parts/crypto-primitives-K5.md` §7 |
| a keyed name | none (`E244`'s `name` under `x-name`, `crypto-primitives/K19`; inside the payload in the keyed record, `shrednet/SN32`'s) | 16 B | `.planning/REACH-MODEL.md:626`; `records/author-calls.md:638`; `docs/arcs/parts/crypto-primitives-K5.md` §7 item 2 |
| the commitment | none (`crypto-primitives/K50`'s `commit-of`, once per published value in the signed publication record) | 64 B | `records/author-calls.md:638`, `:670`, `:673`; `docs/decisions/decision-domain-commitment.md`; the reach model holds no line for it yet (`docs/arcs/parts/crypto-primitives-K77.md` §6 item 3) |

| profile | pair | H | payload | ceiling | header | total |
|---|---|---|---|---|---|---|
| pool, LAN segment | `(2048 8)` | 8 | 2048 B | none | 336 B | 2404 B |
| tether | `(1024 8)` | 8 | 1024 B | none | 336 B | 1380 B |
| radio | `(256 3)` | 3 | 256 B | 500 B | 126 B | 402 B |
| ceremonial, rotating tag | none (a route kind, no pair of its own) | 8 | 2048 B | none | ~384 B, no blinding element | ~2.4 KB |

The header is H slots of link id, key and check, at the slot widths
`parcel-field-width` states; the total is the pair field, header, payload and tag, which is
`parcel-length`. The reach model's `~304 B` and `~134 B` take a 16 B key,
a 16 B MAC and a 32 B blinding element and leave the tag out
(`docs/arcs/parts/shrednet-SN10.md:62`). The ceremonial row's figures are
the reach model's estimates (`:633`) and the check reads neither. The
500 B ceiling is the reach model's figure (`:632`): no radio is named
and no source is pinned.

**The grammar the check reads.** A table is found by its header row,
exactly as printed. `parcel field` is one backticked arm of
`ParcelField` or `none (<owner>)`. On a row naming an arm, `admits` is
`<a> B`, `<a> to <b> B`, `<a> or <b> B` or `medium`, the profile's
payload; on a `none` row it is the line's figure in prose and is not
read. `line` is provenance and is not read. `pair` is a backticked
`(<n> <h>)` or `none (<reason>)`, and H and payload equal it. `ceiling`
is `<n> B` or `none`. Header and total are exact bytes on a row with a
pair, and prose, not read, on a `none` row. Each table's header row occurs once in this file, the line after it is the separator `|---|`, H is a decimal numeral, and payload is `<k> B`.

**The output map the output budget check reads.** One row per output: every value of E207's three label sums, and every `crypto/` module. A row's line names one field row of the table above by its `field` cell, or is `none (<reason>)`, an output with no wire site.

| output | stated | line |
|---|---|---|
| `x-seal t64` | label | per-hop check |
| `x-seal t128` | label | none (a compartment, a disk block, the record: storage, `docs/arcs/parts/crypto-primitives-K27.md:145`; the parcel's end-to-end site is the pair's, `records/author-calls.md:696`) |
| `x-tag t64` | label | none (memory and inter-piece sites, `docs/arcs/parts/crypto-primitives-K27.md:141`, `:143`) |
| `x-tag t128` | label | none (memory, cached verdict and converted signature sites, `docs/arcs/parts/crypto-primitives-K27.md:144`, `:146`) |
| `x-keystream` | label | none (a stream, length-preserving) |
| `x-wrap` | label | none (no wire site ruled; per-hop key material is `shrednet/SN30`'s and `SN31`'s) |
| `x-name` | label | a keyed name |
| `g-seam-name` | label | a seam name |
| `g-commit` | label | the commitment |
| `d-link` | label | none (a derived key leaves only through derive's key type) |
| `d-route` | label | none (a derived key) |
| `d-slice a-hop` | label | none (a derived key) |
| `d-slice a-holder` | label | none (a derived key) |
| `d-slice a-asker` | label | none (a derived key) |
| `d-epoch` | label | none (a derived key) |
| `d-commit` | label | none (the lock and compartment seals, storage, `docs/arcs/parts/crypto-primitives-K19.md:204-206`) |
| `d-ratchet rs-node` | label | none (a derived key) |
| `d-ratchet rs-next` | label | none (a derived key) |
| `crypto/poly1305` | 16 B (RFC 8439 §2.8; `E254`) | the end-to-end tag |
| `crypto/chacha` | none | none (a keystream, length-preserving) |
| `crypto/keccak-p` | none | none (the permutation, internal) |
| `crypto/prim` | none | none (field arithmetic, internal) |
| `crypto/shamir` | none | none (a share is an in-memory value with no encoding and no wire site is ruled; `crypto-primitives/K40` moves this row when it lands) |
| `crypto/shamir-refresh` | none | none (as `crypto/shamir`) |
| `crypto/domain` | none | none (labels are absorbed, never sent) |
| `g-log-link` | label | none (the record's link and head, storage; whether the head travels is `KC74`'s, `docs/arcs/parts/crypto-primitives-K63.md:1087-1088`) |
| `g-log-agg` | label | none (inside the sealed state; it does not travel) |
| `d-log lk-start` | label | none (a derived key) |
| `d-log lk-seal` | label | none (a derived key) |
| `d-log lk-mac` | label | none (a derived key) |
| `d-epoch-mode nm-duplex` | label | none (a derived key) |
| `d-epoch-mode nm-chacha` | label | none (a derived key) |
| `d-epoch-mode nm-parent` | label | none (a derived node) |
| `d-child nm-duplex` | label | none (a derived key) |
| `d-child nm-chacha` | label | none (a derived key) |
| `d-child nm-parent` | label | none (a derived key) |

**The grammar the output budget check reads.** The map is found by its header row, exactly as printed. `output` is a backticked label value as the witness prints it, or a backticked `crypto/<module>`. `stated` is `label` on a label row; on a module row it is `<n> B` with its basis in parentheses, or `none`. `line` is one field row's `field` cell exactly, or `none (<reason>)`. On a field row a map row names, `admits` is `<a> B`, `<a> to <b> B` or `<a> or <b> B`, read on `none` rows too.

The label values are `E207`'s step 1 (`docs/elements/specs/E207-domain-separator-SPEC.md:96-98`); a value added there takes its row in the same change, and so does a new `crypto/` module (`keyix` and `keyguar` at `E214`'s build). `crypto/domain` is `E207`'s module and is not yet in `lib/crypto/`; the check builds after it (`docs/arcs/parts/crypto-primitives-K77.md` §6). Of the 36 rows (29 labels, 7 modules; ⚑ 2026-11-22: 23 and 17 until `E207`'s re-audit added the two `d-ratchet` labels, `docs/elements/specs/E207-domain-separator-SPEC.md:459`; ⚑ 2026-11-23: 25 and 18 until CP-103's five labels and CP-108's six, `docs/elements/specs/E207-domain-separator-SPEC.md:694-698`, `docs/elements/specs/E207-domain-separator-SPEC.md:1004-1007`), 30 outputs carry a ruled size: 3 held a line before 2026-11-22 (`x-seal t64`, the duplex's 8 B per-hop check; `g-seam-name`; the pair's 16 B tag), 2 travelled with no line until the keyed-name and commitment rows above were added (`x-name` at 16 B, `g-commit` at 64 B), and 25 have no wire site. The KEM, the signature, the PAKE, the wide-block peel and `K47`'s window identifier hold no ruled size and have no module or label today, so they have no row until one is ruled (`docs/arcs/parts/crypto-primitives-K77.md` §5, decision 11).
