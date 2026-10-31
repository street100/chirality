---
node: banks/custody
layer: bank
tier: depth
indexes: [modules/modules-custody, definitions/secure-datum-model, definitions/memory-model, goals/key-custody, arcs/key-custody-arc, decisions/decision-deployment-custody, decisions/decision-domain-commitment]
related: [banks/ceremony, banks/wire, banks/capability, banks/evidence-and-split, banks/memory, banks/profile, modules/modules-custody, definitions/secure-datum-model, definitions/trust-boundary, definitions/split-role, goals/key-custody, goals/password-manager, arcs/key-custody-arc, arcs/crypto-primitives-arc, decisions/decision-deployment-custody, decisions/decision-domain-commitment, decisions/decision-poly1305-key-generator, decisions/decision-crypto-inner-loop-zero, glossary, status-ledger, open-edges]
status: draft
updated: 2026-10-30
---

# Bank: custody

> **What a bank is.** The depth tier under the thin relational notes in
> `docs/`. A bank holds the full *refraction* of ONE concept: what it is, the
> shards it decomposes into with their principled homes and honest build-state,
> the cross-cuts where one shard *is* a shard of another concept, and the
> native monoliths it gets mistaken for.
>
> **Why this bank exists.** Custody is the classification of a datum: under
> which layer's key it is sealed, what its seal is bound to, where it sits, how
> it is split, how long its tag is, how it is shared and revoked, and how a
> rollback is caught. Elsewhere that question is answered once for a whole
> disk, a whole vault or a whole secrets manager. Here it is answered per datum
> by its type, and the answers live in eleven homes across two arcs, a goal, a
> definition, a module note and some thirty author rulings. The recurring
> misfire is to reach for the monolith ("encrypt the disk", "put the key in the
> TPM") and miss that most of the design is ruled and almost none of it is
> built. Build-state is AUTHORITATIVE from `records/conformance-map.md` and
> [[definitions/status-ledger]]; every claim below says whether it is built,
> in flight, designed, ruled and undesigned, or open.

**Marking.** A ruling is cited to its row in `records/author-calls.md`. A
session reading the author has let stand and has not ruled is marked **(S)**.
A built thing is cited to its code. A proposal awaiting the author is called a
proposal and carries its open row.

---

## 1. The concept in chirality

**The one-sentence truth.** Every datum is sealed under the key of the layer
that holds it, its seal bound to the datum's own context, its place hidden
under a navigation key, and its type declaring every layer that applies; a key
is a fresh draw or a derivation made inside the ceremony from a split whole,
and nothing encrypts everything from one stored master.

**What custody IS.**

- **A chain of layers, each sealing the one below.** The outer layer, then a
  user's or a service's compartment, then a bundle, then an entry's key
  (`.planning/ENCRYPTION-MAP.md:132-140`). Whoever opens one layer finds only
  separately sealed things under their own keys (`key-custody/KC81`,
  `docs/arcs/key-custody-arc.md:528`). A service's place is its parent in the
  key chain, on its own under the outer layer or inside a user
  (`records/author-calls.md:634`).
- **Derive-not-store, under no root.** `records/author-calls.md:599` rules the
  reading of derive-not-store that governs custody, verbatim: *"Interaction
  wise we want no root"*. Whatever must encrypt everything is a root split into
  pieces that exist whole only inside a ceremony. `:604` rules that the
  ceremony recombines the split in register custody, derives each layer's
  working key under its own label, and shreds the whole before it ends. So a
  key is drawn fresh, or it is derived inside the ceremony from a split whole,
  and the *not store* half of derive-not-store holds without the *one master*
  half.
- **A per-datum policy carried by the type.** A datum's type declares which
  layers apply and the compiler weaves the mechanism
  (`docs/definitions/secure-datum-model.md:133-145`; `docs/modules/modules-custody.md:37-43`).
  Requirement 9 of the crypto arc names the four placements a guarantee takes
  in a signature and makes each minimum a profile's
  (`docs/arcs/crypto-primitives-arc.md:1159-1184`).
- **A cost argument, stated as one.** The secure datum model's guarantee is
  exponential cost from independent layers (Rule A, a guaranteed multiplier;
  Rule B, independence; `docs/definitions/secure-datum-model.md:25-30`), with
  the working window irreducible (`:149-151`). Custody inherits that verb: the
  types prevent a wrong key, context or use from constructing, the tags detect,
  and the memory layers raise cost (`.planning/CRYPTO-COVERAGE.md:122`).

**What it IS NOT.**

- **A vault product.** A vault is one store under one key behind one service.
  Here the vault is a bundle inside a compartment, one layer of a chain, and
  the per-instance form of the secure-store instinct
  (`docs/decisions/decision-deployment-custody.md:29`).
- **Full-disk encryption unlocked once at boot.** The author's direction for
  the canonical memory and storage goal, verbatim:
  *"like luks with layers but tresor style and active instead of one time at
  boot full unlock no layers"* (`.planning/ENCRYPTION-MAP.md:112-117`). A
  compartment unseals on demand and seals on close, and its key sits in the
  register vault while open (`.planning/ENCRYPTION-MAP.md:180-189`, a proposal
  **(S)**).
- **Derive-from-one-master.** `docs/definitions/secure-datum-model.md:66-68`
  still states *"One master secret lives only in registers"*, and
  `docs/definitions/memory-model.md:71-72` still says to derive from the
  register root. `records/author-calls.md:604` names the first text as owing an
  amendment. Under `:599` and `:604` no such master exists.
- **Identity in the crypto layer.** No crypto module names a user, principal,
  holder or permission. E219 enforces it: `lib/evidence/user-refusal.chiral`
  refuses such a name in a crypto extent, gated by Phase 44
  ([[definitions/status-ledger]] row at `docs/definitions/status-ledger.md:208`).
  Who may open what is the user and capability model's, above custody
  ([[banks/capability]]).

**How it is realized in code.** Four pieces exist, and none of them is custody
as this bank describes it.

| piece | code | rung |
|---|---|---|
| the linear `Secret`, one guarded exit | `lib/capability/secret.chiral:21`, externs at `:36`, `:41`, `:45`; its header reads *"No crypto here: seal takes already-plaintext bytes"* at `:12-13` | SEEDED: type-checks and does not lower (`docs/definitions/status-ledger.md:245`) |
| ChaCha20-Poly1305, RFC 8439 | `aead-seal` at `lib/crypto/poly1305.chiral:217`, `aead-open` at `:245`; key, nonce and aad are untyped `Bytes` (`:3-9`) | built, gated on RFC 8439's vectors (`.planning/CRYPTO-COVERAGE.md:33`); no module outside the two crypto modules calls it (`records/author-calls.md:696`, measured 2026-10-14) |
| Shamir over GF(256) | `sh-split` at `lib/crypto/shamir.chiral:82`, `sh-join` at `:179` | ENFORCED, E220, Phase 42 (`docs/definitions/status-ledger.md:206`) |
| share refresh and re-issue | `sr-join` at `lib/crypto/shamir-refresh.chiral:142`, `sr-refresh` at `:185`, `sr-reissue` at `:195` | ENFORCED, E221, Phase 43 (`docs/definitions/status-ledger.md:207`) |

A grep of `lib/` for `compartment` and `navigation` returns nothing, measured
2026-10-30. Layers, compartments, wrapped keys, navigation and bound contexts
are all absent from the code. The conformance map files the custody bulk as
*"Vapor beyond secret seed"* (`records/conformance-map.md:127`).

**Classifying a datum.** The bank answers eight questions about any datum, one
shard each.

| question | shard |
|---|---|
| which layer's key seals it | 1, the layer chain |
| what its seal is bound to | 2, the seal and its bound context |
| where it sits | 3, navigation |
| is it split, and at which rung | 4, the split and its rung |
| how long is its key, its tag, its name | 5, the three sizing knobs |
| how a rollback is caught | 6, freshness and rollback |
| how it crosses to another compartment, and how that ends | 7, sharing and revocation |
| what its type must declare | 11, the per-datum policy |

Shards 8 to 10 hold what every datum shares: the cache law, no clear byte in
RAM, and the floor.

---

## 2. The refraction: the shards, their homes, their build-state

### Shard 1: the layer chain · **BUILD (E56)**
- **What.** Four layers, each wrapping the keys of the one below: the outer full
  encryption of memory and storage, seen into only through register custody; a
  user's compartment or a service's; a bundle, top-level or nested; an entry's
  key (`.planning/ENCRYPTION-MAP.md:132-140`). Opening a layer yields only
  sealed things below it (`key-custody/KC81`, `docs/arcs/key-custody-arc.md:528`),
  which requirement 7 reads as layers that wrap keys and leave data sealed once
  (`docs/arcs/crypto-primitives-arc.md:161`). Each layer's working key is derived
  in the ceremony under its own label, so a compromise of one layer yields that
  layer (`records/author-calls.md:604`). A service inside a user has its key
  wrapped under the user's, cannot open while the user is closed and seals when
  the user locks; a service on its own opens under its own dedication
  (`records/author-calls.md:634`). The owner's position deletes and moves a
  compartment and reads none (`KC81`).
- **Home.** `key-custody/KC85` (service compartment), `KC86` (outer layer),
  `KC56` (the sealed compartment), `KC57` (the view), at
  `docs/arcs/key-custody-arc.md:611`, `:612`, `:337`, `:338`; storage is the
  same chain pointed at disk (`.planning/ENCRYPTION-MAP.md:178-196`, a proposal
  **(S)**).
- **Build-state.** Ruled in shape, undesigned, no code. `KC85` to `KC88` read
  `open` and `unminted`; `KC86`'s own design question is how a layer whose key
  is whole only in a ceremony serves each operation between ceremonies
  (`docs/arcs/key-custody-arc.md:612`). The conformance row is E56, BUILD
  (`records/conformance-map.md:127`).

### Shard 2: the seal and its bound context · **BUILD (E214, E244)**
- **What.** A seal binds the datum's context, so a sealed piece moved, swapped,
  spliced or replayed under another context fails its tag. The context is the
  datum's id, owner, version and place **(S)**, the session's reading under
  `records/author-calls.md:617`, restated as fact at `:619`; the use label
  joins it from requirement 9's type indices (key, context, use label, peer,
  channel; `docs/arcs/crypto-primitives-arc.md:1162-1167`) and from E207, which
  opens every duplex input with a label from a closed set
  (`docs/elements/catalog.md:656`). Requirement 8 makes the binding a type: a
  keyed module's output is indexed by its key and context, so use under the
  wrong key or context does not construct
  (`docs/arcs/crypto-primitives-arc.md:162-180`). That carrier is
  `crypto-primitives/K36`, elaborated as E214 (`docs/elements/catalog.md:663`).
  The seal is the 12-round duplex, the one keyed mode for sealing, tags,
  keystream and key wraps (`records/author-calls.md:639`), elaborated as E244,
  whose `seal-committed` and `open-committed` serve lock and compartment seals
  alone (`docs/elements/catalog.md:675`). A lock holds only an opaque handle,
  the nonce, the ciphertext and the tag, with its binding in its bundle entry
  (`docs/goals/key-custody.md:152-163`, condition 2).
- **Home.** the seal: `crypto-primitives/K19` and E244; the index: `K36` and
  E214; the label: E207; the site-to-family table:
  `records/author-calls.md:696`.
- **Build-state.** In flight at the SPEC stage. E244's SPEC is `audited`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:6`) and
  its build waits on E205's step 4, E250 and E251
  (`.planning/DISPATCH-QUEUE.md:935`). E214
  reads `Not built`. The checker accepts a data-term index and refuses a
  mismatch at it, and lowering a concrete index is unbuilt, GAP-29
  (`docs/arcs/crypto-primitives-arc.md:180`). The one built seal is the pair's
  `aead-seal` (`lib/crypto/poly1305.chiral:217`), its key and nonce untyped, and
  `records/author-calls.md:696` gives it one site, a parcel's payload sealed end to end.

### Shard 3: navigation under a register-held key · **BUILD**
- **What.** Where a compartment sits and how it is found is derived under a
  navigation key, a keyed permutation over positions, so a dump or a DMA read
  shows no structure (`KC81`, `docs/arcs/key-custody-arc.md:528`; M5 at
  `.planning/ENCRYPTION-MAP.md:54`). The navigation key is held in registers
  TRESOR-style under the register root's spec `KC62`
  (`docs/arcs/key-custody-arc.md:343`). On disk, block locations derive under
  the same key (`.planning/ENCRYPTION-MAP.md:186`, a proposal **(S)**). For a
  Shamir share, navigation is the third of three layers the author ruled, so a
  share cannot be located without the key (`records/author-calls.md:617`).
- **Home.** `KC81`'s second part, `KC62`; the uniform-entropy layer of
  `docs/definitions/secure-datum-model.md:81-84` is what it multiplies.
- **Build-state.** Ruled and undesigned, no code. It needs register custody,
  which [[definitions/trust-boundary]] places at rung 2
  (`docs/definitions/trust-boundary.md:127-129`); rung 1 reaches it only through
  `records/author-calls.md:600`, `unreviewed`.

### Shard 4: the split and its rung · **BUILD (E56, E220, E221)**
- **What.** The split sits at the top of each tree, and each lock key sits whole
  only as an entry inside its sealed parent bundle
  (`docs/goals/key-custody.md:164-169`, condition 3). The author ruled the
  split's rung question, verbatim: *"We need to specify we need shamir +
  encrypting everything in compartments + making the process of navigating to
  parts of a shamir entirely encrypted tresor style so rung stops mattering so
  much"* (`records/author-calls.md:617`). Three layers: Shamir shares, each
  share sealed in its own compartment under its own key, and navigation to a
  share encrypted (Shard 3). A tampered share fails its own seal and is named,
  which is T3's tamper-evidence carried by the seal **(S)**. The rung is a grade,
  T0 to T3 per axis, and composition takes the weaker
  (`records/author-calls.md:616`; algebra A7 at
  `.planning/CAPABILITY-USER-MODEL.md:80`). Plain Shamir at T2 carries the
  catch *"Not tamper-evident"* (`PRINCIPLES.md:173`), so anything where silent corruption
  matters sits at T1 or T3 (`PRINCIPLES.md:176-178`;
  `docs/modules/modules-custody.md:24-26`).
- **Home.** `native-protocol/N7` for Shamir; `custody-split` in
  [[modules/modules-custody]]; the rung in the type is `key-custody/KC41`
  (`docs/arcs/key-custody-arc.md:322`).
- **Build-state.** Split and join are built and ENFORCED (E220,
  `lib/crypto/shamir.chiral:82`, `:179`; `docs/definitions/status-ledger.md:206`),
  and so are refresh and re-issue under a climbing split index (E221,
  `lib/crypto/shamir-refresh.chiral:185`, `:195`;
  `docs/definitions/status-ledger.md:207`). The per-share seal, the share's
  compartment and the rung as a type are unbuilt. `custody-split` is DESIGNED
  (`docs/modules/modules-custody.md:13-14`), and the goal records that the split
  does not yet name its rung (`docs/goals/key-custody.md:358-362`).

### Shard 5: the three sizing knobs · **BUILD (E212, E217)**
- **What.** Three knobs, each sized by its own question
  (`.planning/ENCRYPTION-MAP.md:31-35`).

  | knob | rule | standing |
  |---|---|---|
  | the key | 256 bits everywhere, sized by who can record and for how long | **(S)**, the session's sizing rule (`.planning/ENCRYPTION-MAP.md:33`) |
  | the tag | 8 B only where gathered pieces assemble into nothing meaningful, 16 B otherwise, a profile guarantee per kind of site carried in the type; a short tag is the keyed permutation's, and a shortened polynomial tag is barred | ruled, `records/author-calls.md:637`, verbatim *"8b only if there is no meaningful information that could be contructructed acrost gathering pieces"*; the per-site lengths are **(S)** |
  | the name | 16 B keyed inside a domain, 24 B unkeyed at the stranger seam, rides every reference | ruled, `records/author-calls.md:638`, the reading confirmed by the author |
  | the collision guard | a 64 B commitment once per published value, in the signed publication record, witnessed | ruled, `records/author-calls.md:638`, verbatim *"I want collision concern and everything else to be separated because we are doing that"* |
  | the in-domain commitment | a value one member publishes to another carries the 64 B commitment in the domain's own record, indexed by its keyed name; a value only its builder takes owes none | dissolved by derivation, [[decisions/decision-domain-commitment]] (`docs/decisions/decision-domain-commitment.md:154-158`), author's veto kept (`records/author-calls.md:685`) |

  The session's per-site application of `:637` **(S)**: 8 B for an answer
  between two pieces bound to its run, the per-hop check, and a memory datum
  bound to its address and version; 16 B for a memory datum with no version, a
  compartment, a disk block, a cached verdict, the record, and a parcel's
  payload end to end. The tag family per site is `:696`: the duplex everywhere
  but the parcel payload, which keeps the pair.
- **Home.** E212, the output length read from the use label
  (`docs/elements/catalog.md:661`); E217, the mark by regime
  (`docs/elements/catalog.md:666`); `crypto-primitives/K27`, `K50`.
- **Build-state.** Ruled; E212 and E217 read `Not built`. The tag rule's
  enforcement in the type rests on E214's label index (Shard 2).

### Shard 6: freshness and rollback · **BUILD (E221)**
- **What.** A seal catches alteration and passes an older validly sealed copy
  put back. The author ruled where freshness lives, verbatim: *"Just make it so
  only the thing that unlocks knows freshness and thing that unlocks requires a
  hard to forge knowledge of it"* (`records/author-calls.md:619`). The session's
  reading **(S)**: the current version enters the key derivation inside the
  ceremony, each update derives the next key and shreds the last, and a copy
  put back is sealed under a key that no longer exists. Uniqueness of a nonce is
  kept apart from storage freshness (`records/author-calls.md:682`, a direction
  given): a seal at rest takes a nonce derived from its content and context
  (SIV), so a rolled-back store replays at most the same nonce for the same
  content; a wire session takes a fresh epoch per open; a persistent counter is
  admitted only on the hardware tier that holds a forward-only one. Encryption
  of the store does not stop rollback, and detecting a restored seal stays
  `K64`'s outside anchor (`:682`, FD-111). On disk, a keyed tree over the blocks
  keeps its root's version in the unlocker (`.planning/ENCRYPTION-MAP.md:187`,
  a proposal **(S)**). A whole-device restore at rung 1 is a named limit,
  converted only by a hardware monotonic counter (`records/author-calls.md:591`).
- **Home.** `key-custody/KC47` (`docs/arcs/key-custody-arc.md:328`),
  `crypto-primitives/K30` (nonce discipline), `K64`; hardware counters at
  `KC68`, `KC70` (`:349`, `:351`).
- **Build-state.** One built piece: `sr-join` refuses a share set whose split
  index differs from the ceremony's current one, and `sr-refresh` refuses an
  index that does not climb (`lib/crypto/shamir-refresh.chiral:142`, `:185`;
  `docs/definitions/status-ledger.md:207`). The current index is the caller's
  argument and nothing persists it. Everything else is ruled and undesigned,
  and the SIV construction at rest is open at `records/author-calls.md:736`. A
  VM image restored before an open replays the kernel's random output where the
  hypervisor exposes no VM Generation ID, so a fresh epoch can repeat; whether
  the canonical profile refuses such a VM is open at `:690`.

### Shard 7: sharing and revocation · **BUILD (E43)**
- **What.** The author ruled cross-compartment access, verbatim: *"cross
  compartment just needs to be dedicated allowed"* (`records/author-calls.md:635`).
  Nothing crosses a compartment by coincidence; a block is referenced from two
  compartments only where a dedication says so, and deduplication by keyed mark
  runs within one compartment. A profile sets whether the other user also needs
  a key; the canonical profile requires both. The two modes **(S)**: with a key,
  the content key is wrapped for the other user, who opens unaided; with a
  dedication alone, the other holds no key and reads through something of the
  sharer's that is running (`.planning/ENCRYPTION-MAP.md:203-209`). Revocation
  of a user who held a key is ruled in three parts (`records/author-calls.md:636`):
  re-wrap the per-item keys under a fresh compartment key at once and shred the
  old; re-seal the data under fresh per-item keys in the background,
  high-value first; share the most sensitive things by dedication alone. Lazy
  re-sealing is a lighter profile's option. What was already opened or copied
  no scheme undoes (`.planning/ROOT-AUDIT.md` R7).
- **Home.** the dedication `key-custody/KC84` (`docs/arcs/key-custody-arc.md:553`),
  sharing `KC90` (`:616`), revocation `KC91` (`:617`) over rotation `KC49`
  (`:330`); the epoch per capability, advanced at revoke, is algebra A8
  (`.planning/CAPABILITY-USER-MODEL.md:81`).
- **Build-state.** Ruled, rostered, undesigned, no code. The broker's grant and
  revoke have no code (`docs/definitions/status-ledger.md:243`), E43
  BUILD (`records/conformance-map.md:138`).

### Shard 8: the cache law for cached facts · **BUILD**
- **What.** A cached fact is a tag under its owner's key over the object's
  identity, the verifier's identity and version, the epoch and the use label
  (`crypto-primitives/K45`, `docs/arcs/crypto-primitives-arc.md:701`). The
  verifier's version is a bound field, so an upgrade invalidates every entry
  the old version made and each verdict is re-derived at first use; canonical
  takes that, a lighter profile may take a named lower rung, and a
  comparison-based parity gate is planned (`records/author-calls.md:630`). A
  signature is checked once at receipt and the item retagged under the
  receiver's key (`K46`, `:702`). Sealed outputs and tags may be prepared ahead
  and held anywhere; keystream and keys are banked only inside custody, since
  banked keystream in RAM opens the bytes it will cover
  (`.planning/ENCRYPTION-MAP.md:367-371`, **(S)**).
- **Home.** `crypto-primitives/K44` to `K46`; sites M8 and B3
  (`.planning/ENCRYPTION-MAP.md:57`, `:88`).
- **Build-state.** Ruled, rostered, no design. The verdict cache holds no row
  (`.planning/CRYPTO-COVERAGE.md:59`).

### Shard 9: no clear byte in RAM · **BUILD (E56, E42)**
- **What.** The author's canonical aim is a TRESOR style that *"never puts clear
  in memory and instead it outputs as it calculates into a field with another
  layer of obfuscation that shreds after use"* (`.planning/ENCRYPTION-MAP.md:112-117`).
  The proposal **(S)**: the working vault is the vector registers, wrapped on
  preemption under a key in the debug registers; working data sits in RAM under
  a keystream whose key lives only in registers, unmasked on load and masked on
  store, and destroying the key erases the window in one step; one operation
  enters a critical section, unwraps down the chain in registers, computes,
  sends results out sealed or masked, and shreds (`.planning/ENCRYPTION-MAP.md:119-130`).
  The mask is full strength and takes the published round count
  (`.planning/ENCRYPTION-MAP.md:280-282`). Its limits: a masked window is
  malleable, so what outlives the operation goes back sealed with a tag; the
  pattern of lines touched is visible; code on the CPU reads registers
  (`.planning/ENCRYPTION-MAP.md:146-149`). The working window itself is
  irreducible (`docs/definitions/secure-datum-model.md:149-151`).
- **Home.** `key-custody/KC89` (`docs/arcs/key-custody-arc.md:615`) beside
  `KC62`; the register root is E42's register-root half; the memory side is
  [[banks/memory]] Shard 9.
- **Build-state.** A proposal, its call `records/author-calls.md:662`
  `unreviewed`, with research `KC3` and `KC94` owed first. `secret-wipe`
  (`lib/capability/secret.chiral:45`) is declared and does not lower
  (`docs/definitions/status-ledger.md:245`); `secret-reveal` returns bytes it
  cannot zero.

### Shard 10: the floor, 4 KB and zero allocation per block · **BUILD**
- **What.** The author ruled the floor, verbatim: *"realistically just fitting
  on 4kb is the minimum"* (`records/author-calls.md:628`), with constant sealing
  and opening across many layers as the run-time expectation. Requirement 5
  holds every primitive to the floor its target declares, with no allocation
  in an inner loop (`docs/arcs/crypto-primitives-arc.md:139-141`). Per layer,
  the key below costs one 24-round derivation or two 12-round duplex calls to
  unwrap, each from a precomputed keyed state (`:161`).
- **Home.** requirement 5; `crypto-primitives/K20`'s allocation instrument;
  [[decisions/decision-crypto-inner-loop-zero]], `superseded`, its header naming
  the narrowed row (`docs/decisions/decision-crypto-inner-loop-zero.md:10`).
- **Build-state.** The built pair fails the per-block zero today: ChaCha20
  allocates 5,776 B per 64-byte block, so one block exceeds the 4 KB floor, and
  Poly1305 allocates 168 B per 16 B (`records/author-calls.md:715`, measured
  2026-10-14). The per-block zero for every kernel a target links holds under
  both survivors of `:715`; whether a once-per-call copy that grows with the
  message counts is open there. The pair's rework is `crypto-primitives/K56`
  to `K58`; `K57` and `K56` are minted as E253 and E254, E254's SPEC audited
  and E253's blocked on R1 (`.planning/DISPATCH-QUEUE.md:951`).

### Shard 11: what a datum's type must declare · **BUILD (E56)**
- **What.** The per-datum policy: confidential, register-keyed, integrity by MAC
  or Merkle, versioned, clear window bound, refresh interval, split k of n,
  constant time (`docs/definitions/secure-datum-model.md:135-140`). Requirement
  9 names the four placements every guarantee takes in a signature: type
  indices (key, context, use label, peer, channel); grades in and out (secrecy
  label, rung, evidence tier, a key's data budget); the witness a check
  returns; and effects (`docs/arcs/crypto-primitives-arc.md:1162-1167`). Each
  minimum is a profile's, the canonical profile at its strictest; a value made
  under a lower minimum carries the lower grade, and a strict consumer refuses
  it by type (`:1168-1176`). The grades are the algebras A3 compartment view,
  A4 ownership, A5 user, A6 secrecy and A7 rung
  (`.planning/CAPABILITY-USER-MODEL.md:76-80`).
- **Home.** `datum-policy` in [[modules/modules-custody]]; requirement 9; the
  profile's guarantees clause ([[banks/profile]]).
- **Build-state.** Designed, nothing built. Requirement 9 rests on the grade
  carrier (queue GS2), the secrecy label on `Bits n`, and the profile's
  guarantees clause, *"none of it built"*
  (`docs/arcs/crypto-primitives-arc.md:1186-1189`).

---

## 3. Cross-cuts: where a shard of custody IS a shard of another concept

**C1 · Every key is born or recombined in the ceremony (Shards 1, 4, 6 ↔
[[banks/ceremony]]).** A layer's working key is derived inside the ceremony
(`records/author-calls.md:604`), every recombination runs the ceremony's
handling with factors always present (`:605`), and the freshness the unlocker
holds is the ceremony's to advance (`:619`). A dedication, the act that lets a
user share across compartments, is made through a ceremony (`KC84`). Custody
says what a key seals; the ceremony bank says how the key comes to exist and
who may ask for it.

**C2 · The wire is custody's outermost crossing (Shards 2, 5, 6 ↔
[[banks/wire]]).** A parcel's payload is the one site the pair keeps
(`records/author-calls.md:696`); the per-hop check is an 8 B duplex tag; a
wire session takes a fresh epoch per open where a seal at rest takes a derived
nonce (`:682`); the name rides every reference at 16 or 24 bytes and the
commitment once per publication (`:638`). The sites are W1 to W8 and S1 to S3
(`.planning/ENCRYPTION-MAP.md:63-80`). A value leaving its compartment for the
wire changes position and keeps its seal.

**C3 · A view is a capability crossing, and revocation is a re-key (Shards 1,
7 ↔ [[banks/capability]]).** Holding a compartment's capability and viewing
it are possession and exercise, two facets with different referents
(`docs/goals/key-custody.md:73-75`), and the view is algebra A3, gated on view,
write or neither (`KC57`). A capability is the yes a typed key match returns
and names no holder (`records/author-calls.md:620`); a user holds nothing and
is a typed verifier beside possession (`:614`). Revocation in the capability
bank's Shard E has three shapes, and its third, copied evidence re-keyed, is
this bank's Shard 7.

**C4 · The split's rung is the evidence ladder (Shard 4 ↔
[[banks/evidence-and-split]]).** T0 to T3 are `PRINCIPLES.md` §5's rungs
(`:169-174`), and custody-split covers T1 and T3
(`docs/modules/modules-custody.md:21-26`). The ceremony record is a split
truth, copies held by independent writers at T1 (`records/author-calls.md:612`).
The outbound confinement membrane E73, *"encrypt-if-secret"* at the A to B
crossing (`docs/elements/catalog.md:282`), is the seal applied where a typed
value enters untyped memory, and it has no code.

**C5 · Sealed memory is a memory discipline (Shards 1, 9 ↔ [[banks/memory]]).**
The sealed compartment builds over `memory-discipline/M8` and `M9`, the
region-indexed buffer and the sandboxed seal (`docs/arcs/key-custody-arc.md:337`).
Zeroize and register-root custody are [[banks/memory]] Shard 9. Memory-model
commitment 5 states the secure datum model as a memory commitment
(`docs/definitions/memory-model.md:71-81`).

**C6 · Every minimum is a profile line (Shards 5, 11 ↔ [[banks/profile]]).**
The tag length, the rung, constant time and the evidence tier are named
minimums a profile sets (`docs/arcs/crypto-primitives-arc.md:1168-1176`). On
an OS instance a changed minimum runs the instance ceremony
(`docs/arcs/crypto-primitives-arc.md:1177-1179`). The canonical profile is the most hardened
(`:605`), so a person who configures nothing gets the strictest custody.

---

## 4. Cases: the datum in hand, classified

Each case reads: the datum; its key; what the seal binds; where it sits; its
split; its tag; its state. Lengths follow Shard 5; **(S)** marks a session
reading.

**Case 1. A password in a vault entry, at rest.**
- Key: the entry's key, wrapped under the bundle's, under the user's
  compartment, under the outer layer (Shard 1). Bound to the entry's id, owner,
  version and place **(S)**.
- Sits: under navigation (Shard 3). Split: the split sits at the top of the
  tree, the entry is whole inside its sealed bundle
  (`docs/goals/key-custody.md:164-169`).
- Tag: 16 B **(S)** by the duplex, committed (E244's `seal-committed`,
  `docs/elements/catalog.md:675`; the vault at rest is a duplex site at
  `records/author-calls.md:696`).
- State: ruled; E244 in flight at SPEC; no compartment exists. Two goal rows
  collide with the rulings: password-manager condition 3 derives the vault key
  through `K35`'s one-seed hierarchy, and condition 2 admits `K26`, a cipher
  with no tag (`docs/goals/key-custody.md:338-346`).

**Case 2. The same password in RAM while it is shown.**
- Key: the operation's mask key in registers, under the masked-window proposal
  (Shard 9). Bound to its address and version if it carries one **(S)**.
- Sits: in the register vault and the masked window. Split: none in the window.
- Tag: 8 B if bound to address and version, 16 B otherwise **(S)**, on what
  outlives the operation.
- State: the `Secret` exit is SEEDED and does not lower
  (`docs/definitions/status-ledger.md:245`); the window is open at
  `records/author-calls.md:662`; at layer G1 a machine owner instrumenting the
  stall live sees that one operation's plaintext
  (`docs/goals/key-custody.md:310-315`). The display seam is `KC75`.

**Case 3. A chat message in a compartment.**
- Key: the compartment's key at rest (site M3); the outer layer in memory (M1,
  M2). In transit, a parcel's payload under the pair end to end (C2).
- Bound to: id, owner, version, place **(S)**; at rest also the compartment.
- Sits: under navigation. Split: none.
- Tag: 16 B at rest **(S)**; 16 B end to end on the wire; 8 B per hop.
- State: ruled. The pair is built and called by no module outside the crypto
  modules (`records/author-calls.md:696`); no compartment exists.

**Case 4. A cached verdict.**
- Key: its owner's key. Bound to: the object's identity, the verifier's
  identity and version, the epoch and the use label (`K45`); the object's name
  read at 24 bytes (`docs/decisions/decision-domain-commitment.md:104-106`).
- Sits: in the owner's compartment **(S)**. Split: none.
- Tag: 16 B (`.planning/ENCRYPTION-MAP.md:57`, **(S)**).
- State: ruled at `records/author-calls.md:630`; the verdict cache holds no row
  (`.planning/CRYPTO-COVERAGE.md:59`).

**Case 5. The ceremony's record.**
- Key: a working key; entries chained by a digest over the permutation and each
  sealed (`KC74`, `docs/arcs/key-custody-arc.md:498`).
- Split: a split truth, copies held by independent writers, T1
  (`records/author-calls.md:612`); one device's stall lacks independent writers
  (KS-60).
- Tag: 16 B per entry **(S)**.
- State: ruled; the response to a broken record is profile-set with the
  canonical one the full handling (`:612`), read as refuse, alarm, record and
  re-genesis **(S)**; re-genesis is unrostered.

**Case 6. A chunked file at rest.**
- Key: AEAD per chunk under the compartment's chain (site M9); a keyed tree,
  its root keyed for the guarded lookup and a node keyed only at levels whose
  sibling paths are seen outside the domain (`records/author-calls.md:692`).
- Bound to: compartment, index and version per block
  (`.planning/ENCRYPTION-MAP.md:185`, **(S)**); the nonce derived from content
  and context (`:682`).
- Sits: block places under the navigation key **(S)**. Split: none.
- Tag: 16 B per block **(S)**. Name: a keyed mark of 16 B (E217's chunked form,
  `docs/elements/catalog.md:666`).
- State: ruled pieces; the SIV construction is open (`:736`); E217 not built.
  Deduplication runs within this compartment alone (`:635`).

**Case 7. That file shared with a second user, by key and dedication.**
- Key: the content key wrapped for the other user **(S)**, beside a dedication
  (`KC84`). Canonical requires both (`records/author-calls.md:635`).
- Revoke: re-wrap the per-item keys under a fresh compartment key at once,
  shred the old, re-seal the data in the background high-value first (`:636`).
- State: ruled, rostered `KC90`, `KC91`, undesigned.

**Case 8. The same file shared by dedication alone.**
- Key: none held by the other user. The sharer's running service reads for
  them, and while the sharer is locked it works only through a background
  service left up (`.planning/ENCRYPTION-MAP.md:203-209`, **(S)**).
- Forge: one thing to forge where Case 7 has two. Revoke: drop the dedication.
- State: ruled as a profile's option; the most sensitive things go this way
  (`records/author-calls.md:636`).

**Case 9. The same owner on two devices.**
- Key: one content key wrapped per user dedication and per device is the
  session's recommendation (`records/author-calls.md:581`, `unreviewed`).
- A domain member is read as any holder of the domain key, a device as much as
  a person (`docs/decisions/decision-domain-commitment.md:191-194`).
- State: open at `:581`'s second half, rostered `KC53`.

**Case 10. A sealed block rolled back to an older copy.**
- Caught by: the unlocker's freshness (`records/author-calls.md:619`); the
  version in the key derivation **(S)**; the keyed tree's root version in the
  unlocker **(S)**.
- The derived nonce keeps a rolled-back store from reusing keystream across
  contents; the restored seal still opens, and detection is `K64`'s (`:682`).
- A whole-device restore at rung 1 is a named limit (`:591`).
- State: ruled; one built piece for shares, E221's stale-set refusal (Shard 6).

**Case 11. A value published to a stranger.**
- Name: 24 B unkeyed seam name on every reference. Collision: a 64 B commitment
  once in the signed publication record, witnessed (site S1;
  `records/author-calls.md:638`).
- Claim: a hash-based signature, verified once per fetch then cached as a tag
  (S2, `K46`); category and family open (`:657`, `:658`).
- A sealed private value stored with strangers: which name it carries is open
  (`:664`).
- State: ruled; E217 not built.

**Case 12. A value named only inside a domain.**
- Name: 16 B keyed (E217's `KName`, the duplex under `x-name`).
- Commitment: 64 B in the domain's own publication record when one member
  publishes it to another; none when only its builder takes it
  (`docs/decisions/decision-domain-commitment.md:154-158`).
- State: dissolved by derivation with the author's veto kept
  (`records/author-calls.md:685`); domain key rotation has no row
  (`docs/decisions/decision-domain-commitment.md:195-200`).

**Case 13. A secret in a compression context.**
- The compression fence: a context typed by secrecy label, so attacker bytes
  never share a context with a secret; a length that would reveal content padded
  to a typed size class before the seal; compression over a secret named as a
  timing path (`crypto-primitives/K49`, `docs/arcs/crypto-primitives-arc.md:705`).
- State: rostered. The secrecy label is algebra A6, unbuilt (queue GS2), and
  taint is E59 at no code (`.planning/ENCRYPTION-MAP.md:272-274`).

**Case 14. A key wrapped for a layer below.**
- Key: the layer's working key, derived in the ceremony (`:604`), held in
  register custody for a profile-bounded window under the session's
  recommendation (`records/author-calls.md:589`, `unreviewed`).
- Wrap: one keyed duplex call (`:639`; E244's `wrap-key`), 32 B key plus a 16 B
  tag (site M4, **(S)**); per layer one 24-round derivation or two 12-round
  unwraps from a precomputed state (`docs/arcs/crypto-primitives-arc.md:161`).
- A wrap for an expected share may be prepared ahead; the key itself is banked
  only in custody (Shard 8).
- State: ruled; E244 in flight.

**Case 15. A datum whose profile lowers a minimum.**
- The program compiles; its outputs carry the lower grade, composition takes
  the weaker (`records/author-calls.md:616`), and every consumer that requires
  the stricter minimum refuses them by type
  (`docs/arcs/crypto-primitives-arc.md:1174-1176`, `:1183-1184`). A value tagged
  at 8 B cannot pass where 16 B is required (`:637`).
- On an OS instance the lowered minimum is an instance change and runs its
  ceremony (`docs/arcs/crypto-primitives-arc.md:1177-1179`).
- State: designed in requirement 9; every carrier unbuilt (`:1186-1189`).

**Case 16. A share of the split root.**
- Split: Shamir (E220, built), refreshed under a climbing index (E221, built).
- Key: the share's own compartment key; bound to id, owner, version and place
  **(S)**; located only under navigation (`records/author-calls.md:617`).
- Rung: a grade (`:616`); T3's tamper-evidence carried by the seal **(S)**.
- Loss: recovery has no path (R40, `.planning/ROOT-AUDIT.md:232`).
- State: the arithmetic is built; the seal, compartment and rung type are not.

**Case 17. An autorun service's compartment.**
- Key: derived down the measured chain, its factors all capabilities
  (`KC88`, `docs/arcs/key-custody-arc.md:614`, **(S)** reading of
  `records/author-calls.md:634`'s *"true verification"*).
- Without a hardware anchor the key is recomputable from the disk and the
  genuine measurements, so it is typed at a lower rung
  (`.planning/ENCRYPTION-MAP.md:173-174`).
- State: autorun ruled at `:634`; the class set is a proposal (`:663`); what
  seeds the chain under no root is `KC88`'s.

### The conventional misfires

- **"Keep one master key in the TPM."** → Correction: no root
  (`records/author-calls.md:599`). The whole exists only inside a ceremony and
  is shredded before it ends (`:604`); each layer has its own working key. A
  TPM or secure element is a hardware factor and a monotonic counter at rung 2
  (`KC68`; `docs/decisions/decision-deployment-custody.md:63-66`).
- **"Encrypt at rest and you're done."** → Correction: encryption of the store
  does not stop rollback (`records/author-calls.md:682`, FD-111). A block needs
  a tag bound to its compartment, index and version, freshness held by the
  unlocker, and a sealed cache in place of clear pages
  (`.planning/ENCRYPTION-MAP.md:185-188`).
- **"Dedupe across users saves space."** → Correction: deduplication by keyed
  mark runs within a compartment, and nothing crosses by coincidence
  (`records/author-calls.md:635`). Cross-user dedup reveals that two
  compartments hold one block, which is why it was ruled out.
- **"Re-encrypt lazily on revoke."** → Correction: re-wrap the keys at once and
  re-seal the data in the background (`records/author-calls.md:636`). Lazy
  re-sealing leaves a revoked user able to open what they held a key for while
  the old sealed bytes exist, and stays a lighter profile's option.
- **"Unlock the disk at boot, like LUKS."** → Correction: per compartment, on
  demand, sealed on close (Shard 1; the author's direction at
  `.planning/ENCRYPTION-MAP.md:112-117`).
- **"Use one AEAD everywhere with a 16-byte tag."** → Correction: one keyed mode
  (`records/author-calls.md:639`), the pair kept at its one site (`:696`), and
  the tag sized per site by `:637`; a short tag is the keyed permutation's.

---

## 5. What's genuinely new / unbuilt: the honest residue

Every item stays open here. None is resolved by this bank.

1. **The register vault and the masked window, a proposal.** `KC89`, its call
   `records/author-calls.md:662` `unreviewed`; research `KC3` and `KC94` owed
   first; four obligations named there (rung, keystream reuse on an overwrite,
   a writing device reaching the CPU, spill slots).
2. **The outer layer between ceremonies.** `KC86`'s design question
   (`docs/arcs/key-custody-arc.md:612`), with what the stall holds between
   operations, `KC22` at `records/author-calls.md:589`. `:589`, `:600` and
   `:662` are one call in three parts (`:589`).
3. **The availability classes as a set.** `KC87`, `records/author-calls.md:663`;
   whether a background service inside a user outlives the user's lock,
   `:640`.
4. **The KEM's and the signature's category.** `records/author-calls.md:657`;
   the signature family and a stateful signer, `:658`.
5. **Which name a sealed value carries on the open infrastructure.**
   `records/author-calls.md:664`.
6. **The key-and-context index has no carrier in `lib/`.** `K36`, E214 `Not
   built`; lowering at a concrete index is GAP-29
   (`docs/arcs/crypto-primitives-arc.md:180`). Every bound-context claim in
   this bank waits on it (`.planning/CRYPTO-COVERAGE.md:125`).
7. **The tier carrier.** The rung as a grade and the secrecy label (queue GS2),
   the trust tier in the type (E54, [[banks/capability]] Shard F), and the
   profile's guarantees clause with its conformance check (`KC82`'s U1 to U3).
8. **Register custody at rung 1.** `records/author-calls.md:600` and `KC61`,
   against `docs/definitions/trust-boundary.md:127-129`. Shards 3 and 9 need it.
9. **The coercer.** `KC80` (`docs/arcs/key-custody-arc.md:504`), scheduled
   later by the author; the goal reads *"nothing yet"*
   (`docs/goals/key-custody.md:305-309`).
10. **Recovery.** R40, serious: no path exists, and a share held elsewhere dies
    at the first open it missed (`.planning/ROOT-AUDIT.md:232`; `KC55`).
11. **The seal at rest under a derived nonce.** `records/author-calls.md:736`:
    no published SIV runs over a keyed duplex.
12. **A once-per-call copy against the allocation zero.**
    `records/author-calls.md:715`.
13. **One owner on two devices.** `records/author-calls.md:581`'s second half.
14. **A restored VM repeating a drawn epoch.** `records/author-calls.md:690`,
    whether the canonical profile refuses a VM with no VM Generation ID.
15. **Domain key rotation and what a member is.**
    `docs/decisions/decision-domain-commitment.md:189-200`.
16. **The tracked texts that still state one master.**
    `docs/definitions/secure-datum-model.md:66-71` and `:123-126`, which
    `records/author-calls.md:604` says owe the amendment;
    `docs/definitions/memory-model.md:71-72`; `crypto-primitives/K35` and
    `ownership-and-trust/O14` (`docs/goals/key-custody.md:338-357`). What seeds
    `KC88`'s measured chain under no root is open there too.

Gradient: Shamir and its refresh are ENFORCED, the pair is built and placed at
one site, `Secret` is a type-level seed. The duplex and the label are in
flight at SPEC. The layer chain, sharing, revocation, freshness, the cache law
and the sizing knobs are ruled and undesigned. The register vault and the
availability classes are proposals.

---

## 6. Relational anchors: thin notes that should link INTO this bank

- [[modules/modules-custody]]: `custody-split`, `redundancy`, `datum-policy`,
  all DESIGNED (Shards 4, 11).
- [[definitions/secure-datum-model]]: Rules A and B, the cost-multiplier stack,
  §6 policy, §7 limits (Shards 9, 11); its §3 owes the no-root amendment.
- [[definitions/memory-model]]: commitment 5 (C5).
- [[definitions/trust-boundary]]: the two rungs, register custody at rung 2
  (Shards 3, 9).
- [[definitions/split-role]] and `PRINCIPLES.md` §5: the T0 to T3 ladder and
  "do what you can, and name it" (Shard 4, C4).
- [[goals/key-custody]]: shape conditions 1 to 5, done conditions 1 to 12, its
  state and honest limits.
- [[arcs/key-custody-arc]]: `KC73` to `KC94`, with `KC81` the author's worked
  example of layered compartments.
- [[arcs/crypto-primitives-arc]]: requirements 5, 7, 8 and 9 (Shards 2, 10, 11).
- [[decisions/decision-deployment-custody]]: derive-not-store per instance, keys
  on the rung ladder.
- [[decisions/decision-domain-commitment]]: the in-domain commitment (Shard 5,
  Case 12).
- [[decisions/decision-poly1305-key-generator]]: the pair's one key generator,
  ChaCha20's counter-0 block (Shard 2).
- [[goals/password-manager]]: the vault at rest (Case 1).
- [[banks/ceremony]], [[banks/wire]], [[banks/capability]],
  [[banks/evidence-and-split]], [[banks/memory]], [[banks/profile]]: §3.
- [[definitions/status-ledger]] and `records/conformance-map.md`: the authority
  for every build-state above (E40, E56, E220, E221, E43).
