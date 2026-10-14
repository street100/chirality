---
row: crypto-primitives/K42
arc: crypto-primitives
title: binding a published key to the name a stranger reaches it by, which the ruling keeps public-key as *"binding a public identity to its key"*, `records/author-calls.md:627`, held here as a problem before a signature is assumed. Candidates: a self-certifying name, the key's own mark under `K5`, which moves the binding to whoever hands the mark over; an introduction over an authenticated channel from a relationship, which assumes the introducer; and key transparency, an append-only log over `K6`'s tree in which a substituted key shows, whose published forms still sign the log's head, from memory and unpinned. A signature, `K8` and `K9`, is the solve where none of them reaches. The name is a mark or a route and never a user, requirement 6. Research owed: `KS4`
kind: decision
origin: new
req: 1, 6; reads 2, 7, 9
status: blocked
blocked-on: NEEDS-AUTHOR 7, whether a key's name outlives the key
updated: 2026-10-04
---

# crypto-primitives/K42: binding a published key to the name a stranger reaches it by

The full row is `docs/arcs/crypto-primitives-arc.md:565`. Its research row is
`KS4` at `:581`, unrun. The condition `K50` hands this row is
`docs/arcs/parts/crypto-primitives-K50.md:348-349`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a stranger who holds a name for a published key, and then
  receives key bytes, can tell whether those bytes are the key the name
  denotes. A third party cannot substitute a key under an existing name. The
  name is a mark or a route and never a user. The signed publication record
  that `records/author-calls.md:638` requires has a fixed layout, including the
  name of the key that signs it. `K50`'s condition holds: the record carries the
  64 B commitment beside the seam name, and the log answers a lookup by name
  and by commitment (`docs/arcs/parts/crypto-primitives-K50.md:348-349`).
- **Serves:** requirement 6 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:142-144`), "Nothing in this arc names a
  user. Observable: the crypto modules carry no identity, principal or
  permission type." Also requirement 1 (`:98-101`), "Every primitive here is a
  translation before it is a module". It reads requirement 2 (no entry takes a
  length), requirement 7 (`:145`, a position off the per-hop and per-parcel
  path) and requirement 9 (`:1159`, the four placements and the profile
  minimum).
- **Goal:** [[goals/own-web]], condition 4. It also reads condition 3,
  `docs/goals/own-web.md:43-44`: *"no global namespace and no authority"*.

## 2. What the tree holds

Measured 2026-10-04 at `dfe8bad`.

- **Bank:** no bank names key binding, a public key or a self-certifying name.
  `grep -il "self-certif\|key binding\|public key" docs/banks/` matches only
  `docs/banks/verification.md`, and there the matches are about signatures in
  general. The INDEX's thirteen rows (`docs/banks/INDEX.md:25-37`) hold no
  crypto concept. The concept splits into five shards, each with its own home:
  the name (`E217`), the commitment (`K50`), the signature (`K8`, `K9`), the
  channel that carries the name (`K40`, `K41`, in person), and the log
  (`K6`'s tree, FD-72 surface 9). The bank is owed by the same gap `K50`
  reported (`docs/arcs/parts/crypto-primitives-K50.md:42-48`). This run writes
  one file and does not build it.

### The rulings this row reads

| ruling | what it fixes here | where |
|---|---|---|
| the seam is problems first | "binding a public identity to its key" stays public-key; the refinement centres in-person seeds and secured routes through relationships; the KEM is no focus | `records/author-calls.md:627` |
| tag everything, sign what travels | an answer that travels is signed; the cost of a signature against a tag is a measurement owed | `:618` |
| a capability names no holder | a key match names no holder | `:620` |
| two carriers | the name is 24 B at the seam, and its full length counts against a third party; the commitment is 64 B, once per value, in the **signed** publication record, witnessed on first sight | `:638` |
| one machine | 24 rounds for the unkeyed name and commitment | `:639` |
| the rung is a grade | composition takes the weaker rung, and a tagged answer does not meet a requirement that names a signature | `:616` |
| no authority | reach has no global namespace and no authority | `docs/goals/own-web.md:43-44` |
| open, unanswered here | a domain-named value's commitment `:685`; the keyed tree `:692` (ruled (c) 2026-10-14, CP-51; a public log sits in the seam regime, so `:263` and `:295` stand); the chaining length `:693` | `records/author-calls.md:685`, `:692`, `:693` |

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the seam name: SHAKE256 of `g-seam-name` and the value, 24 B, `SeamName` its own record, `seam-name-of` and a parse at exactly 24 B | `docs/elements/catalog.md:666`, `docs/elements/ledger.md:488` (`E217`); `docs/arcs/parts/crypto-primitives-K5.md:147-160` | DESIGNED, `E217` minted | `K50`, this row |
| the check to `held`, `short`, `over` or `mismatch` over bytes against a name | `docs/arcs/parts/crypto-primitives-K5.md:220-224` | DESIGNED, `E217` | this row |
| a third party substituting content under an existing name meets the name's full length, 192 bits at the seam | `records/author-calls.md:638` | ruled | this row |
| the commitment `Commit`, `commit-check` to `Matched`, and `first-sight` with the verdicts `recorded`, `seen` and `refused` | `docs/arcs/parts/crypto-primitives-K50.md:162-171`, `:224-245` | DESIGNED | this row |
| K50's Q6, "the record's layout, the log, the cosignatures, k of n, where a refusal goes", DEFERRED here | `docs/arcs/parts/crypto-primitives-K50.md:273` | DESIGNED | this row |
| K50's condition: the record carries the 64 B commitment beside the seam name; the log answers by name and by commitment | `docs/arcs/parts/crypto-primitives-K50.md:348-349` | DESIGNED | this row |
| FD-72 surface 7, key binding and transparency: an operator substitutes a key or shows viewers different keys; typed form `Bound p k e` with `p` a principal "above the crypto layer (`K17`)" | `records/findings.md:2758` | published | this row |
| FD-72 surface 9, witnessed logs: a witness refuses a shrink; k of n witnesses; a split view caught by comparison | `records/findings.md:2760` | published | `K50`, this row |
| every detection mechanism "needs a party other than the publisher, standing over time, reading"; CT's log "does none of the work" | `records/findings.md:1306`, `:1302` (FD-52 §6) | published | Shape C |
| a short authentication string over any KEM needs no prior secret and costs a comparison both people make afterwards | `records/findings.md:2862` (FD-74) | published | Shape B's in-person carrier |
| the signature: translation and scheme, stateful against stateless | `docs/arcs/crypto-primitives-arc.md:209-210` (`K8`, `K9`) | open rows | the record, the log's head |
| §11 places the signature only on the mutable pointer layer, and §12 budgets a signed pointer at ~3.3 KB | `docs/arcs/crypto-primitives-arc.md:210` (`K9` cell) | open row | Q7 option (b) |
| signature-to-tag at the receiver | `docs/arcs/crypto-primitives-arc.md:702` (`K46`) | open row | the record after first taking |
| shares over disjoint routes; key distribution through an intermediary | `docs/arcs/crypto-primitives-arc.md:563`, `:564` (`K40`, `K41`) | open rows, `KS2`, `KS3` unrun | Shape B |
| "entropy carried in person over a physical channel ... has no row here" | `docs/arcs/crypto-primitives-arc.md:208` (`K7` cell) | no row | Shape B's in-person carrier |
| the tree mode: Sakura binary tree, 64 B chaining values at `c = 512` | `docs/arcs/parts/crypto-primitives-K6.md:80-89`; `status: blocked` on `:692` and `:693` | DESIGNED, blocked | the log's proofs |
| the user-naming refusal and its gate | `docs/arcs/parts/crypto-primitives-K17.md:19-21` | DESIGNED | every type here |
| positions: per pairing "once per relationship, ever", per ceremony "once per route" (ST) | `.planning/REACH-MODEL.md:509-510` | DESIGNED | requirement 7 |
| the permutation, step 1 of 5; no sponge, name, commitment or signature module in `lib/` | `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral` | IMPLEMENTED in part | nothing here |
| a module exports every constructor; a name reaches a later module without an import | `records/lenses/gaps.md:383` (GAP-28); `records/lenses/problems.md:1574` (PRB-112) | open | every witness here |

### Prior art, pinned and not

| system | what it binds | what it still signs | pin |
|---|---|---|---|
| Tor v3 onion names | *"A hidden service's name is its long term master identity key"*, base32 with a version byte and checksum, 56 characters | the descriptor, under a key blinded per period from the identity key | TORRENDV3:427-430, :495-501 |
| Key Transparency | the operator stores keys *"in a cryptographically protected append-only log"*, so a malicious entry is *"equally visible to both the affected user and the user's contacts"* | a third party *"produces a signature on the most recent tree head"*, *"trusted not to collude with the transparency log to sign a fork"*; under third-party management the log *"only signs new entries"* | AUKEYTRANS:139-149, :443, :455, :538-541 |
| KT without a trusted third party | an anonymous-channel check of the tree head, or gossip between users | gossip is secure only if gossiping users *"form a connected graph"*, otherwise the log *"can present each subset of users with different forks"* | AUKEYTRANS:457-464, :466-474 |
| witness cosigning | a witness verifies a checkpoint *"consistent with their previously recorded state"* and returns *"a timestamped cosignature"*; a witness is *"identified by a name and a public key"* | the cosignature | AUTLOGW:48-51, :53-54, :136 |
| Certificate Transparency | append-only by consistency proofs | the tree head; *"The logs do not themselves detect misissued certificates"* | RFC9162:473-480, :2582-2583, :2603 |

Not pinned, from memory, and owed to `KS4`: SFS's hashed self-certifying
pathnames, where the name is a hash of the key rather than the whole key;
CONIKS; IPNS-style names that are a key's hash over a signed record; and
introductions as published, meaning the PGP web of trust and SPKI/SDSI local
names. No FD row answers `KS4`. A `grep -n KS4 records/findings.md` returns
nothing.

## 3. The delta

The name exists (`E217`), and it already stops a third party substituting
content under an existing name (`:638`). A key's bytes are a value, so
`seam-name-of` over them is defined today. The missing pieces are these:

1. **No binding witness.** `E217`'s check returns `held` for bytes against a
   name and says nothing about what the bytes are. Nothing turns matching key
   bytes into a key that a verifier takes, so a function needing "the key this
   name denotes" can be handed any key.
2. **No provenance on the name.** A self-certifying name binds the key to the
   name and moves the problem to whoever handed the name over. That is the
   row's own cell, and FD-72 surface 7 says the same. Nothing records which
   channel delivered a name, so a name read off an unauthenticated page and a
   name exchanged in person are the same value.
3. **No publication record.** `:638` names a signed record, and `K50`
   deferred its layout here (`K50.md:273`). The signer's key needs a name a
   stranger can check, and only this row supplies one.
4. **No log.** `K50`'s first-sight rule decides one record. The append-only
   structure holding the records, its proofs, its cosignatures, its k of n and
   where a refusal goes are unbuilt and unrostered.
5. **No answer for a key that changes.** A self-certifying name denotes one
   key forever. Rotation and revocation have no row and no ruling.

**Verdict:** a delta. It is smaller than the row reads. Items 1 to 3 are a thin
typed layer over `E217` and `K50`, item 4 is an owed row, and item 5 is the
author's fork.

## 4. The shapes

### Shape A: the self-certifying name, the key's own seam name

- **Form:** a published key is a value, and its name is `E217`'s
  `seam-name-of` over its encoded bytes, 24 B. `bind-check` takes a
  `SeamName` and the received key bytes, runs `E217`'s check, and on `held`
  returns `Bound`, holding the name and the key bytes. A function that needs
  the key a name denotes takes `Bound`. The precedent is Tor v3, where the name
  is the key (TORRENDV3:427). Here the name is a hash, since a post-quantum
  public key is far longer than 24 B. That is SFS's form, unpinned.
- **Costs:** nothing new in the hash. The binding is exactly as good as the
  channel that delivered the name, which is the row's own caveat. One name
  denotes one key forever, so rotation means a new name. A key's owner can
  build two keys under one name at 2^96 (`:638`'s half-length rule). That
  harms no third party, and where the key is published with a record, `K50`'s
  commitment catches it.
- **Forbids:** a third party substituting a key under an existing name, at
  2^192 (`:638`). A name that survives its key, which matters for Q7. A name
  chosen by a person.

### Shape B: an introduction over an authenticated channel

- **Form:** the name, or the key itself as a route-local name, arrives over a
  channel that already authenticates: in person, as shares over disjoint
  routes (`K40`), or from an intermediary both parties share a key with
  (`K41`). The name is public, so the channel owes authenticity and no
  secrecy. Over disjoint routes that is the reliability bound and not the
  secrecy bound, both of which `KS2` asks for (`:579`). In person the check
  can be a comparison both people make, as in FD-74's short authentication
  string (`records/findings.md:2862`).
- **Costs:** a channel per relationship. The introducer is trusted. A name
  introduced to one party cannot be shown to a third as introduced. This shape
  alone gives a route name and no name a stranger can re-check.
- **Forbids:** nothing a substitution needs, when the channel holds. It is
  silent when no relationship path exists.

### Shape C: key transparency, a witnessed log of name and key

- **Form:** a name that is not derived from the key maps to the current key in
  an append-only log. A substituted key shows to the key's owner and to its
  contacts (AUKEYTRANS:144-149). Witnesses cosign heads (AUTLOGW:48-51).
- **Costs:** a standing party that reads the log over time
  (`records/findings.md:1306`), since the log itself detects nothing
  (RFC9162:2582). A signature on every head (AUKEYTRANS:443; AUTLOGW:51), so
  it reduces to `K8` and `K9` and is not a replacement for them. Gossip that
  needs a connected graph, or a forked view per partition (AUKEYTRANS:466-474).
  A lookup reveals which name is asked about, unless the CONIKS-style privacy
  form holds, which is unpinned.
- **Forbids:** an undetected split view, where witnesses are independent and
  monitors are not partitioned (AUTLOGW:290 at `records/findings.md:2760`). It
  is the only shape here in which a name outlives its key without a chain of
  signatures.

### Shape D: a certificate from an authority

- **Form:** a third party signs "this name, this key".
- **Excluded** by `docs/goals/own-web.md:43-44`, *"no authority"*. It is
  listed so the exclusion is visible.

### They compose

A, B and C are not exclusive. Under A the binding is the name, and B is how
the name arrives. C adds what A forbids, a name that outlives its key. The
publication record `:638` already requires is a witnessed log of
`(seam name, commitment)` pairs (`K50.md:224-245`). A key published as a value
with a record therefore reaches that log on first sight with no new mechanism:
under A, substitution is refused by the name and the owner's equivocation by
`K50`'s `refused`. C's separate directory is needed only for Q7's option (c).

## 5. The call

- **Chosen: Shape A as the binding, carried by Shape B, with the publication
  record and its log built for `K50`'s first-sight rule.** Shape C as a
  directory is not built unless Q7 rules (c). The reasons:
  - `:638` already makes the 24 B seam name proof against a third party's
    substitution at its full length, and a key is a value, so the binding
    needs no mechanism beyond `E217`. Its attribution rests on no unpinned
    source: the property is the ruling's, and the precedent is pinned
    (TORRENDV3:427).
  - Shape B is the refinement's focus, in person and secured routes (`:627`).
    It puts the trust where the row's cell puts it, on whoever hands the name
    over, and records it.
  - Shape C's head is signed (AUKEYTRANS:443; AUTLOGW:51), so it does not
    replace `K8` and `K9` and only adds rotation. Rotation is Q7's.
  - Shape D is excluded by goal condition 3.

### What rests on unpinned attribution

| candidate | what is pinned | what is not, owed to `KS4` |
|---|---|---|
| A, self-certifying | the whole-key form (TORRENDV3:427-430); the name's property (`:638`) | the hashed form's published record (SFS); IPNS-style named records |
| B, introduction | the in-person comparison (FD-74, `:2862`) | every published introduction scheme (web of trust, SPKI/SDSI); the route and intermediary forms wait on `KS2` and `KS3` |
| C, transparency | the architecture and its trust modes (AUKEYTRANS); cosigning (AUTLOGW); proofs (RFC9162) | CONIKS and private lookup; a post-quantum signature on a head |
| a signature, the fallback | that every log form above signs its head | "where a signature cannot be replaced", `KS4`'s last clause |

The chosen binding rests on no unpinned row. The rotation fork rests on `KS4`
for option (c) alone.

### The publication record

A record of four fields, in this order, each at a fixed length except the
last:

| field | length | from |
|---|---|---|
| the value's `SeamMark`: `alg`, the 24 B name, `size`, `chunk` | 24 B name plus `E217`'s fields | `E217` |
| the commitment, `Commit` | 64 B | `K50` |
| the signer's key name, a `SeamName` under Shape A | 24 B | this row |
| the signature over the three fields above | the scheme's | `K8`, `K9` |

A reader taking the record first checks the signer's key through `bind-check`
against a name that arrived by Shape B, then the signature, then the
commitment by `commit-check` when it takes the value whole (`K50.md:270`).
After first taking, `K46` may convert the signature to a tag. Anything that
travels on carries the signature (`:618`).

### The log

The log holds records, and `first-sight` decides each one (`K50.md:232-236`).
It answers a lookup by name and by commitment (`K50.md:349`). Append-only by
consistency proofs over a Merkle tree (RFC9162:473-480), whose tree is
`K6`'s. `:692` does not reach it: a public log is in the seam regime and
unkeyed. `:693` does reach it, since every inclusion and consistency proof
carries one chaining value per level, 64 B under (a) and 48 B under (b), and it
stays unanswered. Heads are cosigned by witnesses, each a key name under
Shape A and never a user (AUTLOGW:53-54, requirement 6). A cosignature is a
signature (`K8`, `K9`). The log's build is owed its own row and is not this
element (§6).

### Requirement 9's four placements

| placement | `Bound` and the record |
|---|---|
| type indices | none. The label is `g-seam-name`, fixed inside `E217` |
| grades in and out | public in, public out. The rung of the delivering channel is carried as `via`, a closed sum `in-person`, `routes`, `intermediary`, `logged`, until the grade carrier of `:616` lands, and composition takes the weaker |
| witness | `Bound`, made only by `bind-check`; forgeable until GAP-28 and PRB-112 close |
| effects | none. `bind-check` and the record's parse are total and pure; the log's storage is the owed log row's |

**Requirement 6.** `Bound` holds a name and key bytes, and no principal.
FD-72's `Bound p k e` (`records/findings.md:2758`) loses `p` here, as that row
already places the principal above the crypto layer. `K17`'s gate reads the
module.

**Requirement 7.** `bind-check` runs per pairing, once per relationship, and
at a reader's first taking of a record. No per-hop or per-parcel entry reaches
it, and the signature it waits on sits on the same positions.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The binding's form | RESOLVED | Shape A: `records/author-calls.md:638` for the property, `docs/goals/own-web.md:43-44` excluding D, TORRENDV3:427 as precedent |
| 2 | How the name reaches a stranger | RESOLVED in part | Shape B under `:627`'s refinement. The routes are DEFERRED to `K40` (`docs/arcs/crypto-primitives-arc.md:563`, `KS2`) and `K41` (`:564`, `KS3`). The in-person carrier has no row (`:208`), owed in §6 |
| 3 | The publication record's layout | RESOLVED | the table above, from `:638`, `K50.md:348-349` and `E217` |
| 4 | The record's signature and the head's cosignature | DEFERRED, `K8`, `K9` | `docs/arcs/crypto-primitives-arc.md:209-210`; no scheme chosen |
| 5 | The log: tree, proofs, storage | DEFERRED, `K6` for the tree; the build is owed a row | `docs/arcs/parts/crypto-primitives-K6.md` (blocked); `:693` sets the proof size and stays unanswered; `:692` does not reach a public log |
| 6 | k of n witnesses | RESOLVED as a profile minimum | requirement 9's "by profile" (`docs/arcs/crypto-primitives-arc.md:1159`); the number is a profile's |
| 7 | **Whether a key's name outlives the key: rotation and revocation** | NEEDS-AUTHOR | below |
| 8 | Whether key successions ride `K50`'s witness log or a separate transparency directory, and what CONIKS adds | DEFERRED, `KS4` (`docs/arcs/crypto-primitives-arc.md:581`) | live only if Q7 rules (c) |
| 9 | A key named only by a keyed 16 B name inside a domain | DEFERRED, `records/author-calls.md:685` | a member can build two keys under one keyed name at 2^64, the same fork `:685` holds for values; this row binds at the seam |
| 10 | What bound bytes parse to: a signature key or a KEM key | DEFERRED, `K8`, `K9`; `K7`, `K10` | `docs/arcs/crypto-primitives-arc.md:208-211` |
| 11 | The position class | DEFERRED, `K33` | `docs/arcs/crypto-primitives-arc.md:234`; per pairing and first taking, as above |
| 12 | Where a `refused` verdict's evidence goes | limit | the evidence is two signed records, a value carried like any value; monitoring is reach's, goal condition 3, unopened, with no row. AUKEYTRANS:457-474 gives the anonymous-channel and gossip modes, and the partition risk |
| 13 | A kept constructor for `Bound` | limit, GAP-28 and PRB-112 | the refusal holds for every `Bound` made through `bind-check` |

**Question 7, in plain words.** A self-certifying name denotes one key for
good. If the key is rotated or stolen, every stranger holding the name holds
a name for the old key. **Options.** (a) No: a key's name is its mark forever.
A new key is a new name, reintroduced through relationships and in person, and
a stolen key is announced by a statement the old key signs and witnesses log.
(b) Yes, by succession: the old key signs "my successor is this name", a
chain of signatures on the pointer layer where `.planning/REACH-MODEL.md` §11
already places the signature (`docs/arcs/crypto-primitives-arc.md:210`, ST).
(c) Yes, by a transparency directory, a stable name mapped to its current key
in a witnessed log, Shape C, with the head signed and a reader monitoring over
time. **The session's lean,** for the author: (a) in the canonical profile,
because it holds to `:627`'s focus and adds no standing monitor, with (b) where
a pointer must persist. (c) waits on `KS4`. Under every option, revoking a
stolen key needs one signed statement, so the signature stays in the tree.
`status: blocked`.

## 6. The mint packet

- **Elements:** one. `bind-check`, `Bound`, `via` and the record constrain
  each other: the record's signer field is a Shape A name, and a reader
  checks it through `bind-check`. The log is a separate row because it reads
  the record and the record does not read it.
- **Band:** `UNASSIGNED`. The arc reserves none, so the mint takes the next
  free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Key binding and the publication record: a published key's name is its own seam name, a key matching it yields a Bound, and the name carries the channel that delivered it.** bind-check runs E217's check over a key's bytes against a SeamName and returns Bound, holding the name and the bytes and no principal; a function needing the key a name denotes takes Bound. Bound records via, in-person, routes, intermediary or logged, and composes at the weaker. The publication record is the value's SeamMark, its 64-byte Commit, the signer's key name and a signature over the three, parsed at fixed lengths. No authority signs a binding. | decision | OURS | Not built | Tor rend-spec-v3 §1.2 (TORRENDV3); draft-ietf-keytrans-architecture-08 (AUKEYTRANS); C2SP tlog-witness (AUTLOGW); RFC 9162 §2.1 | SH |`
- **Ledger row:**
  `| E<NN> | keybind | design | key binding: bind-check over E217 to a Bound witness carrying via, and the publication record of SeamMark, Commit, signer key name and signature, with its fixed-length parse | E206, E207, E217, E208 | SH |`
- **The gate,** one native judge on `E208`'s floor
  (`records/author-calls.md:546`), each check with its mutant:
  1. `bind-check` over key bytes whose seam name matches returns `Bound`; one
     flipped byte, a dropped last byte and a name altered in its last byte each
     return a refusal. Mutant: a compare of the first 16 bytes, which the last
     case convicts.
  2. Negative compile: a `SeamName` handed where `Bound` is required fails to
     load, and its twin over a `Bound` runs. Mutant: `Bound` aliased to
     `SeamName`.
  3. The record parse takes 24, 64 and 24 B in order and refuses each field at
     one byte short or over. Mutant: the commitment's length check dropped.
  4. `via` composes at the weaker: `in-person` with `logged` gives the weaker
     of the two, by the profile's order. Mutant: the stronger is kept.
  5. Negative compile under `K17`'s gate: a type naming a principal in this
     module is refused. Mutant: a `holder` field on `Bound`.
  6. When `K8` lands: a signature over the three fields verifies, and one
     changed in any field does not. Mutant: the signer's name left out of the
     signed bytes.
- **Waits on:** Q7; `K8` and `K9` for check 6 and the record's last field;
  `E206`, `E207`, `E217` and `E208` built; `K50`'s mint for `Commit`; GAP-28
  and PRB-112 for `Bound`'s kept constructor.
- **Size:** two new files and one line. `lib/crypto/keybind.chiral`, about 60
  lines: `Bound` and the record with its sum for `via` at about 20, a
  `bind-check` of 10 over `E217`'s check, a parse of 15, and `via`'s order of
  10. This is scaled from `K50`'s estimate of 70 lines for a module of the same
  kind (`docs/arcs/parts/crypto-primitives-K50.md:336-339`). The judge is about
  120 lines, and four fixtures are about 20 lines each, on `K50`'s basis
  (`:340-342`). One `run_phase` line, its number the suite owner's. All
  `unmeasured`.
- **Rows this run would add, and did not:**
  - `records/author-calls.md`: Q7, appended at the end;
  - the arc: a row for the witnessed log, meaning the append-only tree over
    `K6`, inclusion and consistency proofs, cosigned heads and the lookup by
    name and by commitment, with a translation row for RFC 9162 §2.1 under
    requirement 1;
  - the arc: a row for the in-person carrier, which `K7`'s cell says has none
    (`docs/arcs/crypto-primitives-arc.md:208`);
  - a bank for key binding, the name and the commitment, shared with `K50`'s
    owed bank.
- **Research owed:** `KS4` (`docs/arcs/crypto-primitives-arc.md:581`), unrun.
  It pins SFS, CONIKS and the published introduction schemes, and answers
  where a signature cannot be replaced. It decides Q8 and informs Q7. `KS2`
  and `KS3` inform Shape B's routes.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5` (`E217`), `K6`, `K7`,
  `K8`, `K9`, `K10`, `K17`, `K33`, `K40`, `K41`, `K46`, `K50`; `E206`, `E207`,
  `E208`; `records/findings.md` FD-52, FD-72, FD-74.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
