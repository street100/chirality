---
row: crypto-primitives/K22
arc: crypto-primitives
title: the regime split, rescoped to one question — which name a sealed value riding the open infrastructure carries, the seam's unkeyed 24 B or the domain's keyed 16 B
kind: decision
origin: new
req: 2 (the roster's field), read with 7 and 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K22: which name a sealed value on the open infrastructure carries

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The roster cell at `docs/arcs/crypto-primitives-arc.md:223` carries the row's
full title, two amendments and the rescoping of 2026-10-03. The title above is
what is left after the rescoping. The cell itself is unchanged.

## 1. The obligation

- **The row:** the tree states which of the two name types `E217` holds a
  sealed value carries when strangers store and serve it as opaque bytes. The
  choice is the seam's unkeyed 24 B `SeamName` or the domain's keyed 16 B
  `(KName i)`. The stated rule must leave a stranger able to tell a swapped
  parcel from the true one. The rescoping at
  `docs/arcs/crypto-primitives-arc.md:223` takes the rest of the original row
  away: the name/commitment split and the two types went to
  `records/author-calls.md:638`, `K5` and `K50`.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], per the roster
  row's `req` field (`docs/arcs/crypto-primitives-arc.md:223`), "a target below
  its floor fails to construct". The floor here is a name's floor: each name type
  parses at exactly its own length (`docs/arcs/parts/crypto-primitives-K5.md:234-240`).
  Two other requirements bear on the row without being its own.
  Requirement 8 says "a keyed module's output is indexed by the key and the
  context that produced it" (`docs/arcs/crypto-primitives-arc.md:162-163`),
  which is why a keyed name cannot be checked by anyone who lacks the key.
  Requirement 7 makes the wire a budget, so 24 B against 16 B per reference is
  a cost.
- **Goal:** [[goals/own-web]], condition 4 (`docs/arcs/crypto-primitives-arc.md:11-13`).

## 2. What the tree holds

Measured 2026-10-04 against HEAD `c9d7db2`.

- **Bank:** none. No file under `docs/banks/` names a content address, a mark
  or a sealed value (`docs/banks/INDEX.md`, grep 2026-10-04). `K5`'s design
  records the same absence and says a mark bank is owed
  (`docs/arcs/parts/crypto-primitives-K5.md:39-44`). Building that bank is
  outside this run's write surface, which is this file alone, so it stays owed
  under `K5`'s note. The shards are below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the two name types: `SeamName` (24 B, unkeyed, no index) and `(KName i)` (16 B, indexed by `E214`'s key term), with `SeamMark` and `(DomMark i)` over them | `docs/arcs/parts/crypto-primitives-K5.md:147-150`; minted as `E217`, `docs/elements/catalog.md:666`, `docs/elements/ledger.md:488` (state `design`) | DESIGNED, minted, not built | `K50`, `K28`, `K29` designs |
| a keyed name handed where a seam name is required fails to load | `docs/arcs/parts/crypto-primitives-K5.md:102` (probe P3, `load: type mismatch`) | measured at load | — |
| `seam-name-of`: SHAKE256 over a label and any byte string, read to 24 B, total and pure | `docs/arcs/parts/crypto-primitives-K5.md:259`, `:270`, `:301` | DESIGNED | — |
| the deferral into this row: "Which name a sealed value on the open infrastructure carries", DEFERRED(`K22`) | `docs/arcs/parts/crypto-primitives-K5.md:277`; also `docs/arcs/parts/crypto-primitives-K27.md:247` | — | — |
| ruling: name and collision commitment are two carriers and two types; 16 B keyed in a domain, 24 B at the stranger seam; 64 B commitment once per publication | `records/author-calls.md:638`, `ruled`, reading confirmed | ruled | `K5`, `K22`, `K27`, `K28`, `K50` |
| the reach model's claim: a sealed value "rides the **open** infrastructure as opaque bytes and only grant holders read it", "nearly free. The same path as any public value" | `.planning/REACH-MODEL.md:123` (agent tier, supporting only) | model | — |
| the open fork `R24`, "whether unreadable and unreachable are priced separately" | `.planning/REACH-MODEL.md:774` | open | this row (`docs/arcs/crypto-primitives-arc.md:725`) |
| **the register row for this exact question**: "Which name a sealed value carries on the open infrastructure", options (a) two names of two types, (b) keyed name alone held unverified, (c) sealed values off the open infrastructure; recommended (a) | `records/author-calls.md:664`, `unreviewed` | open | this row |
| does a domain value also carry a 64 B commitment | `records/author-calls.md:685`, `unreviewed` (from `K50` question 7, `docs/arcs/parts/crypto-primitives-K50.md:274`) | open | `K50` |
| one construction per carrier during a digest migration | `records/author-calls.md:716`, `unreviewed` (`K28`, `status: blocked`) | open | `K28` |
| sealed-storage composition and a version in a sealed block's key | `records/author-calls.md:712`, `unreviewed`; `docs/arcs/parts/crypto-primitives-K64.md:176-178` | open | `K64` |
| nothing crosses a compartment unless dedicated; no deduplication by coincidence | `records/author-calls.md:635`, `ruled` | ruled | key-custody |
| the stranger-seam scope call that names this row | `records/author-calls.md:594`, `unreviewed`; `records/key-custody.md:458` | open | `key-custody/KC13` |

Nothing under `lib/` or `prog/` holds a mark, a name or a sealed-value
envelope. `E217` is the only name carrier, and it is unbuilt.

**Probes:** none run. The only property this row's types need is that the two
names cannot stand in for each other. `K5`'s probe P3 already measured that, and
no shape below adds a type whose behaviour at load is in doubt.

**Prior art.** The reach model cites a single precedent, Tor v3 onion services
with and without client authorization (`.planning/REACH-MODEL.md:129`). That
precedent concerns reachability and says nothing about naming stored sealed
bytes. The nearest published fork the session knows of is Tahoe-LAFS. Its
storage servers check shares against a hash of the ciphertext, which is a
public name over sealed bytes, while readers hold a key-bearing capability. This
is from memory and unpinned. A grep of `records/findings.md` on 2026-10-04 for
`tahoe`, `convergent`, `storage index` and `ciphertext hash` matched nothing.
A pinned reading of how Tahoe-LAFS and IPFS-style encrypted stores name
ciphertext is owed as a `research` run. It is not a precondition for this
call, because the register row already gives its own grounds.

## 3. The delta

Both name types exist (`E217`), and the rule that a stranger cannot check a
keyed name follows from requirement 8. What is missing is one sentence the tree
does not state: which of the two names the stored sealed bytes carry. Every
option leaves a different build behind it:

- **(a) two names:** the sealed bytes are treated as a public value and named by
  `seam-name-of` over the whole opaque byte string a stranger holds. The
  content keeps its `(KName i)` inside the domain. Both are `E217` types and
  `seam-name-of` already takes any bytes. **Nothing new is built.** The rule is
  a law over `E217`, and the row closes into it.
- **(b) keyed name alone:** a stranger stores bytes under a 16 B name it cannot
  check. `(DomMark i)` cannot be held outside its root's scope
  (`docs/arcs/parts/crypto-primitives-K5.md:155`, probe P4 at `:103`), so a
  stranger-side carrier for an unverifiable keyed name would be new. It also
  reopens the swap the register row names.
- **(c) sealed values stay off the open infrastructure:** nothing is built
  here. Sealed storage then needs gated routes, the priced purchase at
  `.planning/REACH-MODEL.md:124`.

**Verdict:** a real delta, and it is a decision with no build under the
recommended option. The decision is already registered at
`records/author-calls.md:664`, unreviewed. The row cannot close by §3 alone,
because which option holds is the author's call.

## 4. The shapes

### Shape A: the sealed bytes carry a `SeamName`; the content keeps `(KName i)`

- **Form:** a law, with no new type. Every sealed value placed on open
  infrastructure is named by `seam-name-of` over the exact bytes handed to the
  stranger: nonce, ciphertext and tag, as one opaque string. A holder checks a
  parcel against that `SeamName` the same way it checks any public value
  (`E217`'s check). Inside the domain the plaintext keeps its `(KName i)`. The
  two names are never interchangeable (P3).
- **Costs:** 8 B more per reference on the open path than a keyed name (24
  against 16). Each sealed value has two names, so a domain-side index maps
  `(KName i)` to the `SeamName` it is stored under. A fresh nonce per seal
  (`K30`) means re-sealing the same content produces a new `SeamName`, so
  strangers deduplicate nothing, which is consistent with
  `records/author-calls.md:635`.
- **Forbids:** a stranger accepting a swapped parcel, since a substitution costs
  a 24 B second preimage. It also forbids a keyed name on the open path. One
  thing it does not forbid is an owner building two sealed byte strings with
  one `SeamName`, at about 2^96. The register row's grounds for allowing that
  are that "the only publisher [of the sealed bytes] is the owner, so the name
  alone suffices and no commitment is owed" (`records/author-calls.md:664`).
  Whether that holds once a domain shares the sealed bytes with other members
  is what `:685` asks.

### Shape B: the keyed name alone, held unverified by strangers

- **Form:** strangers index sealed bytes by the owner's `(KName i)`, carried as
  16 opaque bytes with no index, and serve them without checking.
- **Costs:** a new unindexed carrier for a keyed name held outside its root
  (`docs/arcs/parts/crypto-primitives-K5.md:155`). A holder cannot detect a
  swapped or corrupted parcel, so detection moves to the reader's open (the
  duplex tag, `K19`), after the bytes have travelled the whole path. The
  resumable, multi-source fetch `K6` rests on would not work for sealed values
  (`docs/arcs/crypto-primitives-arc.md:207`, the per-parcel check). The keyed
  name also becomes a stable tag that a stranger sees on every fetch of the
  same content.
- **Forbids:** nothing on the stranger side. It saves 8 B per reference.

### Shape C: sealed values stay off the open infrastructure

- **Form:** a sealed value is reachable only over gated routes, so it keeps its
  keyed name, and every holder is inside the domain.
- **Costs:** the reach model's pricing goes away. "Unreadable" becomes as
  expensive as "unreachable", which is two half-routes plus a live splice
  (`.planning/REACH-MODEL.md:124`). This is the negation of `R24`.
- **Forbids:** strangers storing private data at all.

The tree does not settle the choice among the three. `:638` settles the two
types, and Shape A is `:638`'s separation applied once more, but the register
row puts that application to the author "open to veto"
(`records/author-calls.md:664`). It is not ruled.

## 5. The call

- **Chosen:** none taken. The session leans toward Shape A, the register's
  recommendation (a), for the reasons `records/author-calls.md:664` gives.
  `R24` is the deciding fork and its register row is unreviewed, so the call
  goes to the author.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which name a sealed value on the open infrastructure carries | **NEEDS-AUTHOR** | registered at `records/author-calls.md:664` (fork `R24`, `.planning/REACH-MODEL.md:774`); no new register row is owed |
| 2 | Whether name and commitment are one type or two | RESOLVED | two: `records/author-calls.md:638`; `E217` and `K50` (`docs/arcs/parts/crypto-primitives-K5.md:64`, `:102`) |
| 3 | The two names' lengths and keying | RESOLVED | 24 B unkeyed at the seam, 16 B keyed in a domain: `records/author-calls.md:638`; `docs/arcs/parts/crypto-primitives-K5.md:147-150` |
| 4 | Under Shape A, which bytes the `SeamName` covers | RESOLVED, conditional on 1 | the whole opaque string the stranger holds. A holder checks what it is handed (`.planning/REACH-MODEL.md:123`, "opaque bytes"; `E217`'s check over bytes, `docs/arcs/parts/crypto-primitives-K5.md:259`) |
| 5 | Whether a sealed value named at the seam also carries a 64 B commitment | DEFERRED(`records/author-calls.md:685`, `K50`) | the register row argues none is owed while the owner is the only publisher. `:685` asks whether domain members are publishers to each other |
| 6 | Which construction a bare seam name was made by | DEFERRED(`K28`, `records/author-calls.md:716`) | one live construction per carrier per profile is `K28`'s recommendation |
| 7 | How a sealed block is keyed and versioned before it is named | DEFERRED(`K64`, `records/author-calls.md:712`) | this row names the sealed output and does not shape it |
| 8 | Whether the stranger seam stays in the key-custody model at all | DEFERRED(`records/author-calls.md:594`, `key-custody/KC13`) | `records/key-custody.md:458` holds `KC13` waiting on this row |

**NEEDS-AUTHOR 1. Which name a sealed value carries on the open
infrastructure.** A private value can be stored with strangers as opaque bytes,
which costs almost nothing. A stranger has to hold it, hand it back and catch a
swap, and a stranger cannot compute a keyed name. **Options.** (a) Two names of
two types. The sealed bytes count as a public value and carry the seam's 24-byte
unkeyed name over exactly the bytes a stranger holds, and the content keeps its
keyed 16-byte name inside the domain. (b) The keyed name alone, which strangers
hold without being able to check it. (c) Sealed values stay off the open
infrastructure and travel gated routes only. **Recommended:** (a). It applies
`:638`'s separation once more: what a stranger checks is the sealed bytes, whose
only publisher is the owner, so a name suffices and no commitment is owed. Under
(b) a holder cannot tell a swapped parcel from a true one. Under (c) unreadable
costs what unreachable costs. Registered as `records/author-calls.md:664`.
Ruling it also settles fork `R24`.

## 6. The mint packet

- **Elements:** none under Shape A. The rule is a law over `E217`, which is
  already minted. The row closes into `E217` once `records/author-calls.md:664`
  is ruled (a). `E217`'s design question 10
  (`docs/arcs/parts/crypto-primitives-K5.md:277`) then reads RESOLVED, and
  `design-to-spec` on `E217` writes one gate check: a holder given a parcel of
  sealed bytes whose `SeamName` differs refuses it (`mismatch`). The mutant it
  convicts is a holder that checks nothing. Under Shape B one element would be
  owed for the unindexed stranger-side keyed-name carrier, and this packet would
  be rewritten. Under Shape C nothing is minted and the row closes with no
  element.
- **Band:** `UNASSIGNED`. The arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`).
- **Catalog row:** none under Shape A. `E217`'s row at
  `docs/elements/catalog.md:666` stands as it is.
- **Ledger row:** none under Shape A. `E217`'s row at
  `docs/elements/ledger.md:488` stands.
- **Size:** 0 files under `lib/`/`prog/` from this row. Under Shape A the cost
  is one law sentence and one gate check in `E217`'s SPEC, roughly 10 lines. The
  basis is `K5`'s gate checks at `docs/arcs/parts/crypto-primitives-K5.md:299-312`,
  which run a few lines each.
- **Arc state:** the row stays `designed` and this artifact stays `blocked`
  until `:664` is ruled. The move to `closed` (into `E217`) belongs to the
  audit and integration step, not to this run.
- **Owed outside this run:** a mark bank (`K5`'s note, `:39-44`) and a pinned
  `research` reading of how published encrypted stores name ciphertext (§2,
  prior art).
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5` (`E217`), `K6`, `K19`,
  `K28`, `K29`, `K30`, `K50`, `K64`; `records/author-calls.md:638`, `:664`,
  `:685`, `:594`.
