---
row: shrednet/SN39
arc: shrednet
title: revisit `crypto-primitives/K5` (`E217`) and `K28`: the mark record is built here with an insecure `fnv1a-64` `alg` arm and the `SN1` index; `E217`'s two regimes become `secure` values of that record, and `K28`'s closed sum admits the insecure arm. Settles which arc owns the record's shape before `SN16` is specced
kind: decision
origin: new
req: 5, 6
status: audited
updated: 2026-11-22
---

# shrednet/SN39: who owns the mark record's shape

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** before `SN16` is specced, one arc owns the shape of the mark
  record (`alg`, `digest`, `size`, `chunk`, `.planning/REACH-MODEL.md:62-82`,
  restated at `docs/arcs/crypto-primitives-arc.md:206`),
  and the design states where four things sit: the insecure `fnv1a-64` arm, the
  `SN1` index, `E217`'s two regimes, and `K28`'s closed sum. Since the author's
  ruling of 2026-11-22 (`records/author-calls.md:793`, option (a)), a party is
  the `K5` mark of its key and a socket is the mark of (party, service). The
  design also states where those two kinds are carried, or why the record does
  not carry them.
- **Serves:** requirement 6 of [[arcs/shrednet-arc]], *"One account of
  shrednet"*, whose observation includes *"`E217`'s design names the insecure
  arm and the index as built here"* (`docs/arcs/shrednet-arc.md:160-165`).
  It also serves requirement 5, *"Insecure says so in its type, and the upgrade
  changes only the index"* (`:156-159`), because the owner of the record decides
  whether `SN32`'s upgrade can land with zero edits outside its producing
  module.
- **Goal:** [[goals/own-web]], condition 3, under the form ruling: every part is
  built now *"in an insecure form whose shape is the secure form's, and
  condition 4 upgrades each in place without changing a shape"*
  (`docs/goals/own-web.md:127-129`). The mark is that table's fourth row
  (`:159`).

## 2. What the tree holds

Measured 2026-11-22 at `dc276f7d`, reading, with four probes.

- **Bank:** [[banks/wire]]. Its §1 lists `Mark` as absent
  (`docs/banks/wire.md:94-97`), and its cross-cut C7 takes `block-id` as the
  mark's precedent for shape and rejects its width (`:524-528`). Shard 6's field
  table gives the mark's digest a line, *"none (`shrednet/SN16`, inside the
  payload) | 32 B"* (`:841`). No bank holds the mark itself.
  `docs/arcs/parts/crypto-primitives-K5.md:39-44` records that a mark bank is
  owed, and it is still unbuilt, so the shards are listed here. Two other banks
  apply: [[banks/erasure]] shard A carries `SN1`'s index (by
  `docs/arcs/parts/shrednet-SN1.md`'s bank line), and [[banks/attack-position]]
  holds the parse and the lookup positions that §5 hands on.

| what exists | where | rung | reached by |
|---|---|---|---|
| the four fields and who reads each: `alg` the verifier, `digest` after the parcel lands, `size` the receiver before it accepts anything, `chunk` the asker's router | `.planning/REACH-MODEL.md:62-72` | DESIGNED | `K5`, `SN16` |
| *"What a mark does not carry. No location, no party, no time, no name, no transport, no path"* | `.planning/REACH-MODEL.md:84-86` | DESIGNED | crypto requirement 6 |
| *"These four fields are what an asker holds"*, and the wire form is a separate thing | `.planning/REACH-MODEL.md:88-90` | DESIGNED | `SN12`, `SN17` |
| `E217`: `SeamName` over 24 B and `(KName i)` over 16 B, two mark records `SeamMark` and `(DomMark i)`, each holding a one-arm `alg` sum, `size` and `chunk`, in `lib/crypto/mark.chiral` | `docs/arcs/parts/crypto-primitives-K5.md:145-160`, `:327`; `docs/elements/catalog.md:666`; `docs/elements/ledger.md:488` | DESIGNED, minted, no SPEC | nothing |
| `K5` rejected one mark type with the regime in `alg`: P3's keyed-against-seam refusal is lost, and crypto requirement 8 asks each keyed output to carry its key term, which an unkeyed name cannot carry | `docs/arcs/parts/crypto-primitives-K5.md:175-184`; `docs/arcs/crypto-primitives-arc.md:162-164` | DESIGNED | `E217` |
| `K28`: one closed sum per carrier, one arm live; *"the bound is set by the weakest arm a build keeps"*; a migration ends when the old arm leaves the sum | `docs/arcs/parts/crypto-primitives-K28.md:135-148`, `:181-194` | DESIGNED, `status: blocked` | `E217`, `K50` |
| `K28` Q8, how a bare name's arm is known while two arms of one carrier are live | `records/author-calls.md:716`, `unreviewed`; `docs/arcs/parts/crypto-primitives-K28.md:227-242` | open | `K28` |
| the name's lengths: 24 B at the stranger seam, 16 B keyed inside a domain; collision is its own carrier, `K50`'s commitment | `records/author-calls.md:638`, ruled | ruled | `K5`, `K28`, `K50` |
| E219's allowed set: a crypto module may name only `prelude/`, `crypto/` and `capability/secret`, and any other owner is refused `ur-foreign`, gated by Phase 44 | `lib/evidence/user-refusal.chiral:45-49`, `:150-153` | ENFORCED | every crypto extent |
| crypto requirement 6: *"the crypto modules carry no identity, principal or permission type"* | `docs/arcs/crypto-primitives-arc.md:142-143` | DESIGNED, held by E219 | every crypto module |
| `CryptoForm`, one constructor `insecure`, in `lib/protocol/shrednet/crypto-form.chiral`; one index constant per part in its producing module; one parameter per part on a composite; every shrednet `data` carries one | `docs/elements/ledger.md:594` (`E341`); `docs/arcs/parts/shrednet-SN1.md:254`, `:258`, `:260` | DESIGNED, specced | every shrednet type |
| `secure` has no constructor until `enforcement/N54`, then `SN44` adds it | `docs/arcs/parts/shrednet-SN1.md:257`; `docs/arcs/shrednet-arc.md:212` | DESIGNED | `SN32` and every upgrade |
| the insecure form writes reserved slots at full width as zeros: `SN10`'s key and tag slots | `docs/arcs/shrednet-arc.md:178` (`E354`) | specced | `SN10`, `SN11` |
| FNV-1a-64, the insecure digest | `lib/protocol/apc.chiral:126-130` | IMPLEMENTED | `block-id` |
| the route primitive is index-free and generic in its step, in `lib/prelude/route.chiral`; the seal primitive is `E258`'s in `lib/memory/seal.chiral` | `docs/elements/ledger.md:603` (`E350`); `lib/memory/seal.chiral:18` | built | `SN18`; the loader |
| ruled (a): a party is the `K5` mark of its key, a socket the mark of (party, service); `SN16` and `SN23` merge, and REACH-MODEL's `Seal` as an address retires | `records/author-calls.md:793`; `docs/arcs/shrednet-arc.md:184`, `:191` | ruled | `SN16`, `SN21`, `SN40` |
| REACH-MODEL re-spelled: the asker holds the party's mark; the pointer is `{key, index mark, sequence, expiry, signature}`; step 3 checks *"the key's mark against the party's mark, then the signature against the key"* | `records/shrednet.md:107-113` (SN-11); `.planning/REACH-MODEL.md:682-689` | DESIGNED | `SN21`, `SN33` |
| `Mark` collides with scriba's editor mark until `scriba/S16` lands; `party`, `Party` and `socket`, `Socket` are free | `docs/arcs/parts/shrednet-SN41.md:236`, `:244`, `:225` | DESIGNED | `SN16` |
| the self-certifying name, the key's own mark, as a binding candidate | `docs/arcs/crypto-primitives-arc.md:565` (`K42`) | DESIGNED | `K42` |
| the wire budget prices the mark's digest at 32 B, *"24 B buys 96-bit security instead of 128"* | `.planning/REACH-MODEL.md:626` | DESIGNED, predates `records/author-calls.md:638` | `docs/banks/wire.md:841` |

### Probes, 2026-11-22

Four scratch programs under this run's scratchpad, run through
`tools/contain/contain.sh` with `bin/chirality run`. They share one head:
`(data CryptoForm () (insecure))`; the three constants `mark-crypto-form`,
`party-crypto-form` and `socket-crypto-form`, each `insecure`; a one-arm
`(data MarkAlg () (fnv1a-64))`; `Chunk` as `K5` probed it;
`(data Mark ((l CryptoForm)) (mark (alg MarkAlg) (name I64) (size (refine I64 (>= 0))) (chunk Chunk)))`;
`(data Party ((l CryptoForm)) (party (pm (Mark l))))`; and the same shape for
`Socket`. The head also holds a generic `mark-make`, producers `mark-of`,
`party-of` and `socket-of` (the last taking a party and a service and making a
mark of both), and readers generic in `(0 l CryptoForm)`. The name is an `I64`,
since the probes test kind and index, not bytes.

| # | form | result |
|---|---|---|
| Q1 | a value mark, a party and a socket made from that party, each read by a reader generic in the index | lowers and runs, exit 12 (2 + 3 + 7) |
| Q2 | `party-name` handed a `(Mark mark-crypto-form)` | `load: type mismatch` |
| Q3 | `socket-name` handed a `(Party party-crypto-form)` | `load: type mismatch` |
| Q4 | `(party (mark-of 5))` read as `(Party party-crypto-form)` | `load: type mismatch` |

So the kinds held as one-field records over one mark record lower with the
index generic (Q1), and a kind confusion is refused at load (Q2, Q3). Q4's
refusal comes from the two constants differing (a stuck constant converts only
with itself, `docs/arcs/parts/shrednet-SN1.md:88`, V3), not from the kind: a mark
made at `party-crypto-form` and wrapped by hand would load, since every
constructor is exported until `enforcement/N54`. That is `SN1`'s standing limit
and applies to every shrednet record alike.

## 3. The delta

The four-field record has two designed homes, and neither of them settles this
row:

1. **The minted home cannot hold the index.** `E217` puts the record in
   `lib/crypto/mark.chiral`. E219 refuses any crypto module that names
   `CryptoForm`, whose owner is `protocol/shrednet/crypto-form`
   (`lib/evidence/user-refusal.chiral:45-49`). So `E217`'s records cannot carry
   `SN1`'s index. `SN32` would also have to retype every holder from
   `SN16`'s record to `E217`'s, which breaks requirement 5.
2. **No owner for the insecure arm.** The roster row has `K28`'s closed sum
   admit `fnv1a-64`. By `K28`'s own rule the weakest arm a build keeps sets the
   bound, so an FNV arm in `SeamAlg` would set the seam bound of every crypto
   build that keeps it.
3. **Two regimes, one record.** The row has `E217`'s two regimes become
   `secure` values of one record. `K5` rejected that form for crypto
   requirement 8.
4. **The kinds have no place.** `records/author-calls.md:793` makes party and socket marks, and no
   design says where the kind is carried. The record's own text says a mark
   carries no party (`.planning/REACH-MODEL.md:84-86`).
5. **The width across the upgrade.** FNV-1a-64 is 8 B and the seam name is
   24 B (`records/author-calls.md:638`). Nothing states which width the insecure name takes.

**Verdict:** a delta of decisions. It mints nothing. Each decision lands in
`SN16`'s design or in a revisit owed to the crypto lane (§6).

## 4. The shapes

Two questions take shapes: who owns the record, and where the kind sits. §5
resolves the others from settled documents.

### Who owns the record

#### Shape A: crypto owns it, and shrednet's insecure mark is a separate record

- **Form:** `E217`'s `SeamMark` and `(DomMark i)` stay in `lib/crypto/`.
  `SN16` builds its own insecure record in shrednet, and `SN32` swaps holders
  over to `E217`'s records.
- **Costs:** `SN32` changes the type of every holder, which is the edit outside
  the producing module that requirement 5 counts. The crypto records cannot
  carry `CryptoForm` (E219), so a seat that requires the secure form has no
  index to read.
- **Forbids:** nothing the other shapes allow that is wanted.

#### Shape B: crypto owns it and admits the insecure arm and the index

- **Form:** the roster row's own wording. `SeamAlg` gains `fnv1a-64`, and the
  crypto records take `CryptoForm`.
- **Costs:** E219 refuses it at Phase 44 (`user-refusal.chiral:45-49`). Under
  `K28`'s weakest-arm rule, FNV would be the seam bound of every build that
  keeps the arm (`docs/arcs/parts/crypto-primitives-K28.md:187-194`).
- **Forbids:** the construction itself, since it does not load under the
  census.

#### Shape C: a primitive in `prelude/`, generic in its `alg` and name types, as route went

- **Form:** `(data Mark ((A (type 0)) (N (type 0))) …)` in `lib/prelude/`,
  holding `size` and `chunk`. Crypto and shrednet each instantiate it.
  `E350` is the precedent (`docs/elements/ledger.md:603`).
- **Costs:** `prelude/` can name neither `CryptoForm` nor crypto's names, so the
  index still rides in shrednet types used as arguments. `K48` reads `size`
  (`docs/arcs/parts/crypto-primitives-K5.md:71`), and `K50` reads `SeamName`
  alone (`:64-65`). One crypto design holds the whole record: `K42`'s
  publication record opens with *"the value's `SeamMark`: `alg`, the 24 B name,
  `size`, `chunk`"* (`docs/arcs/parts/crypto-primitives-K42.md:247`, `:332`;
  designed, `status: blocked`). A crypto instantiation for it would still be a
  second type beside shrednet's indexed one, so the generic layer shares a field
  layout between two types and gives no one record across them. Route went
  to `prelude/` because three routers of its shape already existed
  (`docs/arcs/shrednet-arc.md:210`). The mark has one record that crosses the
  upgrade, shrednet's, so the generic layer constrains nothing a single record
  does not, and *primitive* does not mean `prelude/`: the seal is `E258`'s in
  `lib/memory/`.
- **Forbids:** nothing beyond Shape D.

#### Shape D: shrednet owns the record, and crypto owns the names

- **Form:** the record lives in a module under `lib/protocol/shrednet/`, beside
  `E341`'s `CryptoForm`. It is `(Mark l)`: `alg`, a shrednet closed sum with one
  live arm, `fnv1a-64` today; the name, at 24 B; `size`; and `chunk`. `E217`
  keeps what is cryptographic: `SeamName`, `(KName i)`, `seam-name-of`,
  `kname-of`, the parses at exactly 24 and 16 B, the write bound at `size`, and
  the check that turns a name, a size and bytes into `held`, `short`, `over` or
  `mismatch` (`docs/arcs/parts/crypto-primitives-K5.md:215-224`). The mark module
  calls them. The four-field records and their `alg` sums move out of `E217`.
- **Costs:** `E217` is re-scoped by a revisit in the crypto lane, and `K28`'s
  `SeamAlg` and `DomAlg` become the `alg` arms of shrednet records. Crypto holds
  no mark record, so `K48` and `K6` take `size` and the root as fields.
- **Forbids:** a crypto module naming the index or a party (already refused by
  E219 and requirement 6), and two records for one mark.

### Where the party and socket kinds sit

#### Shape K1: in the holder's type, as one-field records over the mark

- **Form:** `(Party l)` holds one `(Mark l)`, made by `party-of`, the mark of a
  key. `(Socket l)` holds one `(Mark l)`, made by `socket-of`, the mark of an
  injective encoding of the party's 24 B name followed by a service. The mark
  record carries no kind. A party's mark is computed by the same construction
  as a value's mark, so the party's address is the content address of its key.
- **Costs:** two one-field records, each with its own index constant. A holder
  who needs the party behind a socket keeps both, since a mark does not open to
  its content.
- **Forbids:** a value's mark where a party is required, and a party where a
  socket is required, both at load (Q2, Q3).

#### Shape K2: a kind index on the record

- **Form:** `(Mark l k)`, where `k` ranges over a new three-valued kind.
- **Costs:** every holder becomes generic in two indices. It needs a new kind
  and three value names, which the ruling against coined parts
  (`records/author-calls.md:798`) sends back to the existing vocabulary, and
  `Party` and `Socket` are that vocabulary. Until `enforcement/N54`, the index
  is set by an annotation at the constructor (`docs/arcs/parts/shrednet-SN1.md:257`),
  so it holds no more than K1.
- **Forbids:** what K1 forbids.

#### Shape K3: a run-time kind field in the record

- **Form:** a fifth field naming value, party or socket.
- **Costs:** it puts a party into the record, against
  `.planning/REACH-MODEL.md:84-86`. The refusal moves to run time. If the kind
  is absorbed into the digest, a party's mark is no longer *"the mark of its
  key"* (`:793`). If it is not absorbed, it is an unchecked field that can
  disagree with the content.
- **Forbids:** less than K1.

## 5. The call

- **Chosen: Shape D with K1.** Each other owner fails a measured constraint.
  Shapes A and B fail E219 (`lib/evidence/user-refusal.chiral:45-49`). A fails
  requirement 5, and B fails `K28`'s weakest-arm rule. Shape C adds a generic
  layer whose two instantiations stay two types (§4), a layer principle 6
  refuses since it constrains nothing one record does not, and nothing in the
  tree reads *primitive* as *in `prelude/`*. `K42`'s publication record, the
  one crypto design holding the whole record, cannot name shrednet's under
  E219 and is re-read by the revisit owed in §6. Shape D puts the
  record where the asker lives (`.planning/REACH-MODEL.md:88`), with the index
  beside it, and leaves crypto every construction it already designs. K1 keeps
  the ruling's wording, keeps the record free of a party, and refuses a kind
  confusion at load. Within each pair of shapes, K1 holds at least what K2 holds
  and needs no coined name.

**What the ruling becomes in the record.** A party is a mark, held as
`(Party l)`. Its name is the mark of its key, at the regime's length and under
the same construction as any value's name, so anyone holding the key computes
the party's address. The fourth verb asks by that name for a pointer, and step 3
checks the pointer's key against it (`.planning/REACH-MODEL.md:689`). Asking
for the same name by the value verb returns the key's bytes, which the asker
checks against the name as it checks any value. That is the self-certifying
property, not a confusion of kinds, so no kind label enters the digest. A
socket is a mark of the party's name followed by a service. The party's name
has a fixed width, so the encoding is injective for any service encoding that
is itself length-delimited. Prior art: FD-118 pins the self-certifying name,
with SFS's HostID *"a cryptographic hash of that key"* and the server's
location (`records/findings.md:4091`, SFS99:277) and IPNS's name *"simply the
hash of a public key"* (IPNSREC:50). Both still sign what the name serves
(`records/findings.md:4092`), and step 3's signature does the same. SFS's hash
over a key and a location has the
shape of the socket. A query of `records/findings.md` for `multicodec`,
`libp2p-key` and `CIDv1` matched no pin, so CID's in-name content-type code,
which would be prior art for K3, is unpinned. Research on it is owed and
nothing here leans on it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which arc owns the record's shape | RESOLVED: shrednet, Shape D | E219 (`lib/evidence/user-refusal.chiral:45-49`) and crypto requirement 6 (`docs/arcs/crypto-primitives-arc.md:142-143`) keep the index and the party out of `lib/crypto/`; requirement 5 (`docs/arcs/shrednet-arc.md:156-159`) needs one record across the upgrade; Shape C's instantiations stay two types (§4) |
| 2 | What `E217` keeps | RESOLVED | the names, their constructions, the parses at 24 and 16 B, the write bound at `size` and the check over a name, a size and bytes (`docs/arcs/parts/crypto-primitives-K5.md:215-239`). The records `SeamMark` and `(DomMark i)` and their `alg` sums leave it. Writing this into `K5` is a revisit owed to the crypto lane (§6) |
| 3 | Where the insecure arm sits, and what `K28`'s sum admits | RESOLVED | `fnv1a-64` is an arm of shrednet's `alg` sum and of no crypto sum, by `K28`'s weakest-arm rule (`docs/arcs/parts/crypto-primitives-K28.md:187-194`). At `SN32` it leaves the sum as the secure arm enters, since a migration ends when the old arm leaves (`:192-194`). Only the mark module cases over `alg`, so an arm change stays inside the producing module; `SN16`'s gate holds that by census |
| 4 | Whether `SN32`'s move reaches `K28` Q8 | RESOLVED, no | Q8 (`records/author-calls.md:716`) is about two live arms of one carrier. An insecure mark carries nothing sensitive (`docs/goals/own-web.md:125`), so no window keeps FNV names valid beside secure ones, and the FNV arm leaves at once (question 3). Q8 stays open for a later migration from one secure arm to another |
| 5 | The insecure name's width | RESOLVED: 24 B, FNV-1a-64's 8 B and then 16 zero bytes, parsed at exactly 24 | a name whose width changed at `SN32` would change every parcel that carries it (`SN17`), an edit outside the producing module (requirement 5). The form ruling keeps the secure shape (`docs/goals/own-web.md:127-129`), and `SN10` already writes reserved slots as zeros (`docs/arcs/shrednet-arc.md:178`). `K5`'s floor rule, a parse reading exactly its arm's length (`docs/arcs/parts/crypto-primitives-K5.md:234-239`), holds at 24 in both forms. Byte order and the field's carrier type are `SN16`'s |
| 6 | `E217`'s two regimes | RESOLVED in part: the seam regime is a `secure` value of `(Mark l)` at `SN32`; the keyed regime is not | `(Mark l)`'s secure arm is the seam name, SHAKE256 over `g-seam-name` read to 24 B, in the same 24 B. A keyed name must carry `E214`'s key term (crypto requirement 8, `docs/arcs/crypto-primitives-arc.md:162-164`), and `K5` rejected one type holding both regimes (`docs/arcs/parts/crypto-primitives-K5.md:175-184`), so the keyed regime enters as its own shrednet record, indexed by `CryptoForm` and the key term. **Limit, named:** requirement 5's zero-edit count holds for the seam regime. Any consumer that later takes keyed marks is written or edited at `SN32` |
| 7 | The keyed record's shape and which consumers take it | DEFERRED(`shrednet/SN32`) | no domain key exists in the insecure build: `E214` is at `design` (`docs/elements/ledger.md:485`), and `E217` names it as a dependency (`:488`). `K6`'s ruling owes `E217` a band index on the keyed mark, *"`E217` for `(DomMark i b)` on a chunked mark"* (`docs/arcs/parts/crypto-primitives-K6.md:566`), and that change follows the keyed record to `SN32` |
| 8 | Where the party and socket kinds sit | RESOLVED: K1, `(Party l)` and `(Socket l)` over `(Mark l)`; the record carries no kind | `records/author-calls.md:793`; `.planning/REACH-MODEL.md:84-86`; Q2, Q3; §4 |
| 9 | Whether a kind label enters the digest | RESOLVED, no | `:793` makes the party *"the mark of its key"*, the key's own content address, which is the self-certifying property (FD-118). `K23`'s configuration rule: *"A parameter rides in the label exactly when two of its values can run over one input under one construction and one key"* (`docs/arcs/parts/crypto-primitives-K23.md:196`). The kind is no parameter of the construction: a party's name is the value name of its key, the equal output is the property wanted, and the construction has one value to label |
| 10 | The index on each kind | RESOLVED | one `CryptoForm` parameter on each of `Mark`, `Party` and `Socket`, and one constant per part in the producing module, spelled per `docs/arcs/parts/shrednet-SN1.md:254`. All three move at `SN32`, since each one's security is its mark's. Whether the pointer's key is authentic is the pointer's own index, upgraded at `SN33` (`docs/arcs/shrednet-arc.md:201`), and not the party's |
| 11 | The service's type, and who builds `socket-of` | DEFERRED(`shrednet/SN40`) | `SN40` holds the socket among the connection's fields (`docs/arcs/shrednet-arc.md:208`). This row fixes the socket's shape: a mark of the party's name followed by a length-delimited service, held as `(Socket l)` |
| 12 | The record's module name, and the build order against scriba's `Mark` | DEFERRED(`shrednet/SN16`, `scriba/S16`) | a module under `lib/protocol/shrednet/`, named by `SN16` under `SN41`'s check. `SN16` builds after `S16` (`docs/arcs/parts/shrednet-SN41.md:236`) |
| 13 | How crypto rows read a mark without a record | RESOLVED | `K48`'s generator stops at a `size` passed as a refined `I64` (`docs/arcs/parts/crypto-primitives-K5.md:215-217`). `K6`'s root is the name of a `chunked` mark, which the mark module stores. `K50` reads `SeamName` alone (`:64-65`). `K42`'s publication record holds `SeamMark` (`docs/arcs/parts/crypto-primitives-K42.md:247`); E219 refuses a crypto module naming shrednet's record, so the record takes the name and `size` as fields or moves to `SN33`, which builds the published value's commitment (`docs/arcs/shrednet-arc.md:201`). That is `K42`'s revisit (§6, residue 4) |

**Position sweep.** Not applicable to this row. It decides where a record lives
and builds nothing in an exposed position. The 24 B parse of a name from the
wire is [[banks/attack-position]] Shard 4's position, and the name-to-value
lookup keyed by a name nobody trusted is Shard 11's. Both belong to `SN16` and
`SN17`, whose designs sweep them.

No NEEDS-AUTHOR question opens here. The ruling at `:793` is applied and not
extended. Every other question resolves from a settled document or defers to
an existing row.

## 6. The mint packet

- **Elements:** none. This row decides a boundary. `SN16` builds the record, the
  insecure arm, `Party` and the census over `alg`. `SN40` builds `Socket`'s
  service, and `SN32` builds the secure arms and the keyed record. Each mints
  from its own design.
- **Band:** not applicable.
- **Catalog row:** none.
- **Ledger row:** none.
- **What `SN16`'s design reads from here:** Shape D's split; questions 3, 5, 8,
  9 and 10; a census row that no module other than the mark module cases over
  `alg`; refusal rows for a value's mark at a `Party` seat and a party at a
  `Socket` seat (Q2, Q3); and a parse row refusing every length but 24.
- **Size:** none here. The record's cost moves to `SN16`, and the crypto-side
  cost is the removal of two records and two one-arm sums from `E217`'s planned
  module.
- **Residue owed to the crypto lane, not made here** (`crypto-primitives` is
  another lane's arc):
  1. a `revisit` of `crypto-primitives/K5` (`E217`): the records `SeamMark` and
     `(DomMark i)` and the sums `SeamAlg` and `DomAlg` leave `E217` for
     shrednet. `E217` keeps the names, the constructions, the parses, the write
     bound and the check over a name, a size and bytes. Its design names the
     insecure arm and the `CryptoForm` index as built in shrednet, which is
     requirement 6's observation. `docs/elements/catalog.md:666` and
     `docs/elements/ledger.md:488` are re-spelled to match. `K6`'s owed
     `(DomMark i b)` change (`docs/arcs/parts/crypto-primitives-K6.md:566`)
     follows the keyed record to `SN32` (question 7);
  2. a `revisit` of `crypto-primitives/K28`: its Shape A holds, one sum per
     carrier and one arm live, with the two mark sums' home now shrednet's.
     `CommitAlg` stays crypto's with `K50`. The insecure arm is shrednet's and
     leaves at `SN32`. Q8 (`records/author-calls.md:716`) is not reached by
     that move;
  3. the arc cells `docs/arcs/crypto-primitives-arc.md:206` (`K5`) and `:229`
     (`K28`) gain a line naming this boundary;
  4. a `revisit` of `crypto-primitives/K42`: it reads `:793`, so for
     shrednet's party the self-certifying candidate is ruled
     (`docs/arcs/crypto-primitives-arc.md:565`); and its publication record's
     first field, *"the value's `SeamMark`"*
     (`docs/arcs/parts/crypto-primitives-K42.md:247`, `:330`, `:332`), names a
     record that leaves crypto, so the record holds the name and `size` as
     fields or moves to `SN33` (question 13).
- **Residue in this arc and its banks, for their owners:**
  5. `SN32`'s cell (`docs/arcs/shrednet-arc.md:200`) reads *"`alg` gains
     `E217`'s seam and keyed names"*. Under question 6, the seam arm replaces
     `fnv1a-64` in `(Mark l)` and the keyed regime is its own record;
  6. `SN33`'s cell (`:201`) reads *"the seal bound to a key"*. Under `:793` the
     party is the mark of its key and the seal is `E258`'s. SN-11 re-spelled
     `:189` and `:191` and did not reach `:201` (`records/shrednet.md:111`);
  7. the edge table's line *"`SN16` builds the mark record `E217` defines"*
     (`docs/arcs/shrednet-arc.md:134`) no longer holds: `SN16` builds a record
     shrednet defines over `E217`'s names;
  8. `docs/banks/wire.md:841` and `.planning/REACH-MODEL.md:626` price the
     mark's digest at 32 B, and `records/author-calls.md:638` rules 24 B at the seam and 16 B keyed;
  9. the mark bank `docs/arcs/parts/crypto-primitives-K5.md:39-44` named as
     owed is still unbuilt, and under Shape D it is shrednet's to open through
     `doc.py new-bank`.
- **Related:** [[arcs/crypto-primitives-arc]] `K5` (`E217`), `K28`, `K42`,
  `K48`, `K50`; [[arcs/shrednet-arc]] `SN1` (`E341`), `SN16`, `SN21`, `SN32`,
  `SN33`, `SN40`, `SN41` (`E342`); `E219`, `E350`, `E258`.

Every `E#` named here is already minted.

## 7. Design audit, 2026-11-22

**PASS.** No author-tier FLAG. Nothing mints: the row is a decision and §6
states no catalog or ledger row, so `--mint` was not run. A design mints only
the rows its §6 states (`docs/decisions/decision-design-before-mint.md`, call
2), and `shrednet/SN13`, a decision row of this arc with an empty packet, closed
on its audit with its element `unminted` (`docs/arcs/shrednet-arc.md:181`). The
roster row's move from `designed` to `closed` at `docs/arcs/shrednet-arc.md:207`
is the session's, since this run writes only this file.

- **Citation truth.** FIX: `:638` after a REACH-MODEL citation resolved to
  REACH-MODEL's PQ-wall line in §2's last row, §3 item 5 and residue 8; each
  now cites `records/author-calls.md:638`. FIX: §1's record gains its
  human-tier restatement, `docs/arcs/crypto-primitives-arc.md:206`; V3 is
  `shrednet-SN1.md:88`. FIX: question 9 paraphrased `K23`'s configuration rule
  and cited it at `K5:195-198`; it now quotes the rule at
  `crypto-primitives-K23.md:196`, and the argument reads the kind as no
  parameter of the construction. FIX: *"both still sign"* is
  `records/findings.md:4092`. FIX: residue 6 credited SN-11 with leaving
  `:201`; SN-11 named `:189` and `:191` only. REACH-MODEL stays cited where the
  claim is about its own text, as `shrednet/SN41`'s audit left it. Every other
  `file:line` in §2 and §5 was opened and holds.
- **Phantom feature.** None. No mark record is built; `E217` has no SPEC, and
  no crypto-lane edit for this boundary exists in `crypto-primitives-K5.md`,
  `K28.md`, `K42.md` or the crypto arc (grep for `SN39`, 2026-11-22). The mark
  bank is still absent from `docs/banks/`.
- **Shape honesty.** Seven distinct shapes over two questions. FIX: Shape C's
  cost said no crypto row needs the four-field record; `K42`'s publication
  record holds `SeamMark` (`crypto-primitives-K42.md:247`, `:332`). Shape C is
  rejected on that ground instead: a crypto instantiation is a second type
  beside shrednet's indexed one. The call, Shape D with K1, holds; §5,
  question 1 and question 13 carry the correction.
- **Decision discipline.** Each RESOLVED cites a settled document, a ruling or
  a probe. Each DEFERRED names an existing roster row (`SN32`, `SN40`, `SN16`,
  `scriba/S16`). FIX: question 7 and residue 1 gain `K6`'s owed
  `(DomMark i b)` change (`crypto-primitives-K6.md:566`), which follows the
  keyed record to `SN32`. No NEEDS-AUTHOR was answered inside the run; `:793`
  is applied at its subject.
- **Mint packet.** Empty, and sound: the work lands in `SN16`, `SN40` and
  `SN32` by their own designs. Every `E#` named is minted.
- **Position sweep.** Not applicable: the row places a record and builds
  nothing. Shard 4's name parse and Shard 11's lookup are handed to `SN16` and
  `SN17` by name.
- **Prior art.** FD-118 pins the self-certifying name (SFS, IPNS, Tor v3) and
  that each still signs what the name serves. CID's in-name content-type code,
  the precedent for K3, matched no pin (queries `multicodec`, `libp2p-key`,
  `CIDv1`) and is owed research; nothing leans on it.

**Residue checked against the tree.** Items 1 to 4 are owed to the crypto lane
and none is made: `K5`/`E217` (now carrying `K6`'s band change), `K28`, the arc
cells at `:206` and `:229`, and `K42`, which gains its publication record's
`SeamMark` field. Item 8 holds: `docs/banks/wire.md:841` and
`.planning/REACH-MODEL.md:626` still price the digest at 32 B against
`records/author-calls.md:638`'s 24 B and 16 B.

**Next step.** The session closes the roster row, then `SN16`'s design reads §6.
