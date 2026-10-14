---
node: decision-domain-commitment
layer: decision
related: [records/author-calls, records/findings, arcs/crypto-primitives-arc, goals/own-web, goals/key-custody, goals/password-manager]
status: settled
updated: 2026-10-14
---

# Decision: a value one member publishes to another inside a domain carries the 64-byte commitment, indexed by its keyed name

Derived 2026-10-14 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
The check run that follows every dissolution ran 2026-10-14 and held, with
grounds re-cited and the cost scale estimated; the author keeps a veto
([[records/author-calls]] `:685`, the row this note is cited from).

## 0. The fork

**Whether a value named only by a keyed 16-byte name inside a domain also
carries the 64-byte commitment.** `records/author-calls.md:685`, opened from
`docs/arcs/parts/crypto-primitives-K50.md:274`, question 7, stated at
`K50.md:280-293`.

`:638` (ruled, reading confirmed) gives a name 16 keyed bytes inside a domain and
24 unkeyed at the stranger seam, and moves collision resistance to a 64-byte
commitment held once per published value in the signed publication record. The
16 bytes were sized against a party who cannot compute the name: *"keyed and 16
bytes inside a domain, where no outsider computes a name"*. A member holding the
domain key computes names, so a member can build two contents under one 16-byte
name at about 2^64 keyed calls (`K50.md:281-283`). Witnesses outside the domain
cannot compute that name, so `K50`'s commitment, indexed by the seam name,
covers seam-named values only.

## 1. The options

- **(a)** only values named at the seam carry a commitment; a domain's values
  rest on the keyed name alone, and a member's collision is accepted at 2^64.
- **(a')** (a), justified by the author's hypothesis of 2026-10-14, put as a
  question: *"Can you check and confirm but i think so far our handling planned
  would indicate short lived chance of being able to reproduce and use 16 byte
  by usage placement"*. The member's window to build and use a collision is
  short, because of how long a keyed name lives and where it is placed.
- **(b)** a value published inside a domain carries the commitment, in the
  domain's own publication record, indexed by the keyed name and witnessed by
  the domain's members (`K50.md:286-289`).
- **(c)** code alone is the exception: a binary trusted by its digest carries
  the commitment wherever it is shared, and every other domain value follows
  (a). This is `records/author-calls.md:713` option (i) read as the whole rule.
- **(d)** a longer keyed name.
- **(e)** a short-lived domain key, so a collision expires with its key.

## 2. Eliminated

**(e), by `:638`.** It puts a key lifetime where `:638` puts the commitment: the
author's *"I want collision concern and everything else to be separated"* moves
collision off the name, and a name, short-lived or not, *"does not check in its
place"*. A lifetime short enough to beat the work would be a number that sets a
bar (`.planning/protocol/reconcile.md:44`), so were (e) the survivor the verdict
would be `STANDS`. It also defeats the name: a keyed
name is a function of its content under the domain key, run under *"one fixed
nonce per domain key"* (`docs/arcs/parts/crypto-primitives-K5.md:199`), so a new
key renames every value, and every stored use under (a')'s *Use* leg below breaks
at each rotation.

**(d), by `:638`.** The ruled length inside a domain is 16 bytes; `K50.md:292-293`
already sets it aside, and `:638`'s *"I want collision concern and everything
else to be separated"* forbids putting collision back into the name.

**(a'), by measurement of the tree, 2026-10-14.** The hypothesis has two legs and
the lifetime leg fails.

- *Lifetime.* No row gives a domain key a rotation, an epoch or an expiry.
  `K42.md:134-135`: *"Rotation and revocation have no row and no ruling."*
  `docs/goals/key-custody.md:195-200`, condition 6, rotation and revocation:
  *"Unopened, and it holds no arc file."* The A8 epoch
  (`.planning/CAPABILITY-USER-MODEL.md:81`) is per capability and sits in a
  token's tag, so a stale token fails; it is no field of a name. `E217`'s keyed
  name is the duplex under `x-name` with *"no fields"* (`K5.md:193-195`;
  `docs/elements/catalog.md:666`), so no epoch reaches it. `:682`'s fresh epoch
  per open is a wire session key derived from the link key
  (`docs/arcs/parts/crypto-primitives-K30.md:197-201`), and a seal at rest takes
  a content-derived nonce; a keyed name is neither. `E216`'s derivation is
  derive-not-store (`docs/elements/catalog.md:665`), so the same seed and context
  give the same domain key at every derivation. A keyed name lives as long as
  its domain key, and that is unbounded today.
- *The work.* A collision on a 128-bit keyed name is a generic birthday search
  at about 2^64 calls, offline, by a member who holds the key, seen by no
  co-member. For scale, the first chosen-prefix collision on SHA-1, at
  2^63.4, *"required two months of computations using 900 Nvidia GTX 1060
  GPUs"* at 75k US$ (`SHAMBLES:90`, pinned 2026-10-14, origin transcribed from
  the IACR ePrint abstract). One 12-round Keccak-p[1600] call costs about 0.9x to
  2.5x a SHA-1 compression on a CPU (K12PAPER Tables 1 and 2,
  `.planning/sources/K12PAPER.txt:609-610`, `:620-625`, `:786-797`; FD-49,
  `records/findings.md:1036-1046`); the GPU ratio is unpinned. A key holder
  precomputes the key and nonce prefix, so 2^64 is one call per candidate, about
  1.4x to 3.8x that run: 3 to 8 months on the same fleet, or about 100k to 290k
  US$ at 2019 prices, against a key that does not expire.
- *Use.* Keyed names outlive any window that could be drawn. A domain-side index
  maps `(KName i)` to the `SeamName` a sealed value is stored under
  (`docs/arcs/parts/crypto-primitives-K22.md:125-127`). A chunked value's name is
  `K6`'s root (`catalog.md:666`), keyed at the root under `:692` (c), and held
  as long as the value. `K65`'s attack is a name agreed on and acted on later:
  *"a member builds a benign binary and a second one under one name, has the
  first rebuilt and agreed on, and ships the second"*
  (`docs/arcs/parts/crypto-primitives-K65.md:246-248`). A cached verdict reads
  the object's name at 24 bytes (`K45.md:182`, the 24 in its byte count at
  `:196-197`), and `:696` fixes tag families only, so neither adds a keyed-name
  use.
- *Placement, which holds.* A keyed name never leaves its domain: one handed
  where a seam name is required fails to load, and *"neither checks where a
  commitment is required"* (`catalog.md:666`; `K22.md:57`). So a member's
  collision reaches co-members only, and only through a function that accepts a
  name alone. That narrows who is harmed. It shortens nothing.

**(a), by `:638` and `PRINCIPLES.md` §5.**

- `:638` sizes collision by who can build one: *"A collision is built by a
  publisher before publishing, two contents under one name, and only half the
  length counts"*, and *"a function that needs a publisher bound to one content
  takes the commitment, and a name does not check in its place."* A member who
  hands a value to another member is a publisher who can compute the name. Under
  (a) an in-domain function that needs that binding has no carrier, so it is
  either unwritable or it trusts the name, which `:638` bars. `K65`'s code trust
  is such a function.
- `PRINCIPLES.md:193-198`: a requirement names its minimum rung, a lower one is
  taken *"where finite resources force"* it, and the strong rungs go *"where they
  are load-bearing"*. Nothing forces the lower rung. (b) costs what `:638`
  already pays at the seam, 64 bytes and one 24-round pass per published value,
  *"paid per publication and no longer per reference"*, and every reference
  still carries 16 bytes. Binding is load-bearing where one member acts on what
  another published, which `K65` is.
- `PRINCIPLES.md` §5's own mechanism is agreement among independent holders
  (`:149-157`). Under (a) a member can hand two co-members two contents under one
  name and nothing compares them. Under (b) each member records the commitment
  on first sight, which is `K50`'s witness rule run inside the domain.
- Where a domain has one publisher and no other party takes its values, (b) owes
  nothing, by `:638`'s sizing: no other party exists to be shown two contents.
  `:664`, `unreviewed`, reasons the same, *"the only publisher is the owner, so
  the name alone suffices and no commitment is owed"*. So (a) is never better than (b),
  and is worse wherever a second member reads.

**(c), by the same two grounds.** It is (a) with code carved out. The principle
it would lean on reads *"floor the rest on purpose"* (`PRINCIPLES.md:197-198`),
but `:638` binds *"per published value"* and names no class of content, so a
floor by content class leaves a function that needs binding over a document or
vault entry with nothing to take; (b) already floors where binding carries no
load, at values only their builder takes. A document, a
record or a vault entry one member publishes to another is left collidable at
2^64 where no resource forces it (`PRINCIPLES.md:193-198`), and `:638` binds
every published value, with no class of content named. Under (b) `:713` lapses,
as `K65.md:254` states.

## 3. The survivor against the principles

**(b).** A value one member publishes to another inside a domain carries the
64-byte commitment in the domain's own publication record, indexed by its keyed
name, and every member records it on first sight. A value no party other than
its builder takes owes none. Every reference, ask, parcel check and holdings
summary still handles the 16-byte name alone (`:638`, the confirmed reading).

| principle | predicate | (b) |
|---|---|---|
| §1 express everything | the binding a function needs is a type it can take | an in-domain function needing a publisher bound to one content takes the commitment, as at the seam |
| §2 the type is the cost | the cost is in the carrier | 64 B once per published value; the 16 B reference is unchanged |
| §3 govern the ports | the check sits at the crossing | first taking of the record and the witness, as `K50` places them |
| §4 the safe path is cheap | the guarded path costs no more than the unguarded one at use | a reference pays nothing; the guard is paid once at publication |
| §5 split the truth | independent holders agree; the strong rung goes where it is load-bearing | members compare commitments; it is spent only where one member reads another's publication |

**The goals.** `docs/goals/own-web.md:43-44`, condition 3, reach between
instances, runs at the seam, where `K50`'s commitment already applies; (b) adds
nothing there. `docs/goals/key-custody.md:195-200` holds no rotation, which is
why (a') fails and (e) has no ground. `docs/goals/password-manager.md:71-76`
seals one person's vault at rest; one publisher, so (b) owes it nothing.

**The inspiration test.** Git moved off SHA-1 after a practical collision
(`records/findings.md:1281`, `GITHASHTRANS:32`): collaborators with write access
to one repository are the in-group publisher this fork names, and Git's answer
is full collision resistance on the shared content. Git's names are unkeyed, an
assumption `:638` refuses for the in-domain name; the answer transfers to the
carrier `:638` separated out, the commitment. FD-52's finding that every
detection mechanism *"needs a party other than the publisher, standing over
time, reading"* (`records/findings.md:1306`) is met by the members.

## 4. Sources

`SHAMBLES` (`.planning/sources/SHAMBLES.txt`, new pin). `GITHASHTRANS`, through
`records/findings.md` FD-52. `K12PAPER` and FD-49, for the per-call cost ratio. No other outside fact is leaned on; *"about
2^64"* is `:685`'s and `K50.md:283`'s own.

## 5. What it leaves open

- **What a member is.** This note reads a member as any holder of the domain
  key, a device as much as a person, so "a party other than its builder" counts
  a second device of one owner. No row in `K5`, `K42`, `K50` or the arc defines
  it; it owes a home, a `K42` item or an arc requirement.
- **Domain key rotation.** No row gives a domain key a rotation, an epoch or a
  revocation (`docs/arcs/parts/crypto-primitives-K42.md:134-135`;
  `docs/goals/key-custody.md:195-200`). Under (b) a rotation renames every keyed
  name, so whatever row opens it owes a pass re-indexing `K22`'s
  `(KName i)` to `SeamName` index, the keyed roots under `:692` (c), and the
  in-domain commitment's index, and a re-commit if that commitment is keyed.

- **Whether a domain ever has more than one member who reads another's
  publication.** No ruling states it. (b) is correct either way, so this note
  does not need it answered.
- **The in-domain record's layout, its log and who cosigns** in a domain of two,
  where the one reader is the only witness: `K42`, deferred from `K50.md:273`.
- **The commitment's construction and grade over a secret value.** An unkeyed
  64-byte commitment over a domain's secret content lets whoever holds the
  record confirm a guess; whether the in-domain commitment is keyed and how its
  grade is held (`K5.md:257`) is `K50`'s and `K28`'s.
- **The commitment's index type**, `(KName i)` beside `SeamName`: `K50` Q9 and
  `K5`.
- `K22` Q5 (`K22.md:181`), whether sealed bytes named at the seam owe a
  commitment once a domain shares them, re-reads under this note: the plaintext's
  commitment is held in-domain on its keyed name.
