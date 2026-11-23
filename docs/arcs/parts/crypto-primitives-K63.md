---
row: crypto-primitives/K63
arc: crypto-primitives
title: the audit record's chain. **The problem**: `key-custody/KC74` holds an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed under a working key with a 16-byte tag (`docs/arcs/key-custody-arc.md:498`), so a removed or altered entry shows. A chain detects a change inside it and not a truncation at its end or a whole record replaced, and an attacker who takes the working key can rewrite every entry after it. Candidates: a hash chain under `K4` anchored outside the record, which `KC74` already names (`KC82`'s RQ2), and assumes the anchor out of the attacker's reach; forward-secure sealing, each entry's key derived one-way from the last and the last erased, so a key taken today forges no earlier entry, Schneier and Kelsey's and Ma and Tsudik's, named and left unfetched at `records/findings.md:2808`, which assumes erasure is real; and a tree over the record (`K6`), whose root a witness holds and whose inclusion and consistency proofs `K42`'s transparency log shares, which assumes an honest witness or copies held by independent writers (T1). Requirement 6: an entry names a key, a capability or a ceremony and no user, and whether an entry names a person is `KC74`'s and the user model's. Requirement 8 indexes each entry's seal by the record and its position. Research owed: `KG6`
kind: primitive
origin: new
req: 2, 8; reads 6
status: draft
needs-author: []
updated: 2026-11-22
---

# crypto-primitives/K63: the audit record's chain. **The problem**: `key-custody/KC74` holds an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed under a working key with a 16-byte tag (`docs/arcs/key-custody-arc.md:498`), so a removed or altered entry shows. A chain detects a change inside it and not a truncation at its end or a whole record replaced, and an attacker who takes the working key can rewrite every entry after it. Candidates: a hash chain under `K4` anchored outside the record, which `KC74` already names (`KC82`'s RQ2), and assumes the anchor out of the attacker's reach; forward-secure sealing, each entry's key derived one-way from the last and the last erased, so a key taken today forges no earlier entry, Schneier and Kelsey's and Ma and Tsudik's, named and left unfetched at `records/findings.md:2808`, which assumes erasure is real; and a tree over the record (`K6`), whose root a witness holds and whose inclusion and consistency proofs `K42`'s transparency log shares, which assumes an honest witness or copies held by independent writers (T1). Requirement 6: an entry names a key, a capability or a ceremony and no user, and whether an entry names a person is `KC74`'s and the user model's. Requirement 8 indexes each entry's seal by the record and its position. Research owed: `KG6`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the tree holds one construction that turns a sequence of
  custody events into a sealed, chained record. Once captured, its holder
  cannot read, rewrite, drop from the middle, or cut the tail off any entry
  written before the capture without a verifier seeing it. The construction
  also hands out a small public head, so a party outside the record can hold it
  and later catch a whole record replaced, rolled back or forked. Which events
  enter, who appends, where heads are held and what a break triggers belong to
  `key-custody/KC74` and are not this row's.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:102`): *"The permutation is a family
  parameterized only where the mathematics is"*. The record is a configuration
  of the one machine, and no entry point takes a capacity, a rate or a round
  count. It also serves requirement 8 (`:162`): *"A keyed module's output is
  indexed by the key and the context that produced it"*. Each entry's seal and
  the record's aggregate are indexed by the record's key binding and by their
  use, and each entry's position goes into its context. Requirement 6 (`:142`)
  is read and not served: an entry names a key, a capability or a ceremony, and
  no user.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`), *"The
  primitives"*.

### The line between this row and `KC74`

The roster cell asks what is the primitive's and what is the policy's. The
answer is the line below, and every §5 disposition follows it.

| `K63`, the primitive | `key-custody/KC74`, the custody policy |
|---|---|
| the entry frame: position, previous link, sealed body | which events are entries: grant, revocation, ceremony, shred (`docs/arcs/key-custody-arc.md:498`) |
| the link digest, the per-entry seal, the key step, the aggregate | who appends: only the record's holder, append-only by type (`records/author-calls.md:612`) |
| the head `(n, link_n)`, and the check that one record extends an earlier head | where heads go: copies held by independent writers, T1 (`:612`; `records/key-custody.md` KS-60) |
| verify returning `intact`, or the first position that fails, or `short of head` | the response to a break: profile-set, with full handling as the canonical one (`:612`), which `KC82` runs at its step 2 |
| the key-step period as a parameter | the period each profile picks |
| what the construction cannot detect, stated as limits | re-genesis, unrostered (`KC82`'s U4) |

## 2. What the tree holds

Measured 2026-10-04 against the working tree.

- **Bank:** none names a tamper-evident record, an audit log or a hash chain.
  A grep for those terms across `docs/banks/*.md` hits only
  `docs/banks/effect-and-alarm.md:258`, which lists *"the audit trail"* among
  the split truths whose divergence makes an alarm diagnostic. The nearest
  refraction is [[banks/evidence-and-split]]: its T1 shard, copies compared
  (`docs/banks/evidence-and-split.md:56`, `:159`), is the anchor the ruling
  names. The concept has no bank. This run's write surface is this artifact
  alone, so the bank is **owed** and is not built here. The shards it would
  hold are the rows of the table below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the record as a custody row: chained, sealed in the stall, append-only by type, one appender, an outside anchor, profile-set response | `docs/arcs/key-custody-arc.md:498` (`KC74`, restated 2026-10-03) | DESIGNED (row `open`) | `KC82`'s step 2 |
| ruling: prevention first, then a configurable response, with full handling canonical; the record as a split truth, sealed, copies at independent writers | `records/author-calls.md:612` | ruled | `KC74`, `KC82` |
| T1 needs independent writers, and one device's stall has none | `PRINCIPLES.md` table, T1 row; `records/key-custody.md` KS-60 (`:581`) | finding, OPEN | `KC54` |
| what a captured record yields: an altered or dropped entry, caught at step 2; truncation only with an outside anchor (RQ2) | `docs/arcs/parts/key-custody-KC82.md:222`, `:321` | design, `status: blocked` | — |
| the answer to RQ2 and `KG6`: FD-108, see below | `records/findings.md:3870` | OPEN, pinned | this row, `KC74` |
| the one hash: SHAKE256 at capacity 512, exact suffix, a use label as prefix | `records/author-calls.md:670`, `:673` | ruled | E206 |
| one keyed mode: the 12-round duplex carries sealing, tags, keystream, key wraps; derivation at 24 rounds | `records/author-calls.md:639` | ruled | `K19` (`docs/arcs/crypto-primitives-arc.md:220`, `open`, `unminted`) ⚑ *2026-11-22: `K19` is `E244`, SPEC `audited`; this row and the four below it are restated in §7 item 4* |
| the record's tag at 16 B (the session's application, open to veto) | `records/author-calls.md:637` | ruled | E212 |
| collision is the 64 B commitment's concern, and a name's length does not carry it | `records/author-calls.md:638` | ruled | `K50`, E217 |
| Keccak-p[1600, 12 or 24] | `lib/crypto/keccak-p.chiral` (61 lines, step 1 of 5) | building | E205 |
| SHAKE256, the unkeyed instance | `docs/elements/ledger.md:477` (E206); SPEC `status: blocked` on `records/author-calls.md:675` | design | — |
| the use label: `DigestUse`, `DeriveUse`, `DuplexUse` over one tag byte; a new arm is caught by the compiler only once N2 lands | `docs/elements/specs/E207-domain-separator-SPEC.md:96-98`, `:61` | SPEC audited | — |
| the key-and-context index | `docs/elements/ledger.md:485` (E214) | design | — |
| the derivation tree: parallel edges; a node derives, and a leaf never derives | `docs/elements/catalog.md:665` (E216) | design | — |
| whether any edge of that tree is serial, each step erasing its parent (FARFREKEY:78, :174) | `records/author-calls.md:684`; `docs/arcs/parts/crypto-primitives-K35.md:170-194` (Shape C) | `unreviewed`, recommendation none ⚑ *2026-11-22: `ruled` (b) 2026-10-14, naming this record; the edge is `E216`'s `Ratchet` (§7 item 1)* | — |
| the tree mode, which would carry a Merkle log | `docs/arcs/parts/crypto-primitives-K6.md` | `status: blocked` on `records/author-calls.md:693` alone, `:692` ruled (c) 2026-10-14 (CP-51) | — |
| a witnessed append-only log over `K6`, named as a row owed and not opened | `docs/arcs/parts/crypto-primitives-K42.md:364-367` (§6) | design, `status: blocked` | — |
| a whole-device restore undoes state at rung 1: a named limit | `records/author-calls.md:591` | ruled | `KC47` |
| freshness held only by the piece that unlocks, with each version's key derived and the last one shredded | `records/author-calls.md:619` | ruled | `KC47` |
| no sync crossing: `fsync` does not lower | `records/author-calls.md:682` (probe P2 of `K30`) | measured | — |
| a record with a quantity-1 field is not linear; constructors cannot be kept private; names leak across modules | PRB-113 (`records/lenses/problems.md:1588`), GAP-28 (`records/lenses/gaps.md:383`), PRB-112 (`:1574`) | open | every linear head |
| a record, chain or log module in `lib/` | `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral`, `poly1305.chiral`; `grep -rn 'KC74\|audit-log\|hash-chain' lib/` returns nothing | absent | — |

### Prior art, from FD-108 (`records/findings.md:3870`)

The research the row owed, `KG6`, has run. Four pins:
`SCHNEIERKELSEY99`, `MATSUDIK08`, `CROSBY09` and `RFC9162`.

| construction | detects rewrite before capture | detects tail truncation | detects rollback or fork | must sit outside the record | cost |
|---|---|---|---|---|---|
| hash chain with a MAC per entry under one key | yes, for a verifier holding the key | no | no | the key, and an anchor | link + tag per entry |
| Schneier-Kelsey: the key evolves by a hash, and the old key is destroyed (SCHNEIERKELSEY99:366, :387-389) | yes, even against a captor | only when T next sees the log, or with a nonvolatile shutdown marker (:611, :621) | no | T, which holds A_0 | link + tag per entry |
| Ma-Tsudik FssAgg, private-verifiable: μ_i = H(μ_{i-1} ‖ mac_{A_i}(L_i)), each mac erased and two aggregates kept (MATSUDIK08:506-560, :585) | yes | **yes, by any verifier** (:590-591) | no: a captor can start a fresh aggregate | T's commitment at the start (:591-592); per-entry tags never exposed (:720-723) | two tags for the whole log |
| Merkle log with consistency proofs (RFC9162:475, :529; CROSBY09:244) | yes | yes, for an auditor holding a later head | **yes**, for an auditor holding an earlier head | auditors, and gossip among them (RFC9162:215-216; CROSBY09:255-260) | ceil(log2 n) + 1 nodes per proof |

Two limits hold for all four. No construction protects entries written after
the writer is captured (SCHNEIERKELSEY99:107; CROSBY09:355). None prevents
deletion, which only write-once hardware does (SCHNEIERKELSEY99:120-121).

**Not settled by FD-108, and owed as research:**
- the 2009 ACM TOS version of Ma-Tsudik, with its immutable FssAgg forms;
- Bellare-Yee and Itkis;
- any gossip or witness-cosigning specification;
- whether any construction detects truncation of entries not yet exported,
  with no outside party.

## 3. The delta

§2 subtracted leaves five things missing.

1. **No construction exists.** The tree has no entry frame, no link, no
   per-entry seal over a chain, no key step, no aggregate, no head and no
   verifier for them. `KC74` names *"a digest over the permutation"* and a
   16 B tag, and no row builds them (`docs/arcs/crypto-primitives-arc.md:1314`).
2. **`KC74`'s restated shape, one working key, is the weakest row of FD-108's
   table.** Whoever takes the working key can rewrite every entry, and nothing
   on the device catches a cut tail. The ruling asks that reaching a broken
   record be *"really hard"* (`records/author-calls.md:612`), and holding the
   key in registers (`KC62`) does not stop a captor who runs code. What the
   construction can add without an outside party is forward security and
   truncation evidence: a captor cannot rewrite or cut what was written before
   the capture.
3. **The key step needs a derivation edge the tree has not admitted.** A key
   derived one-way from the last, with the last erased, is a serial edge.
   E216's tree is parallel and its leaves do not derive (`catalog.md:665`).
   Whether any edge is serial is `records/author-calls.md:684`, unreviewed. ⚑ *2026-11-22: ruled (b); `E216` admits the edge as `Ratchet` (§7 item 2).*
4. **The published aggregate breaks if a per-entry tag is stored.** A sealed
   entry carries its own tag, and FssAgg's truncation evidence is lost once
   the tags it folds are exposed (MATSUDIK08:720-723). The seal's tag and the
   aggregate's mac therefore have to run under separate keys. That is an
   arrangement of published formulas, and under `records/author-calls.md:621`
   it owes its own evidence.
5. **What stays outside any construction has no stated home.** The limits
   are:
   - total deletion and a fresh genesis;
   - a whole-device restore (`:591`);
   - a fork shown to two verifiers;
   - every entry written after capture.

   Each needs a head held outside the record. Holding it is `KC74`'s through
   T1. Giving it a form a holder can check is this row's.

**Verdict:** a real delta. One construction is missing. It composes E206, the
duplex row `K19`, E207, E214 and E216, and it waits on one author call.

## 4. The shapes

All four use only the ruled machine: SHAKE256 at 24 rounds for links and key
steps (`:639`, `:670`, `:673`), the 12-round duplex for seals and tags
(`:639`), and 16 B tags (`:637`). They differ in what they hold, what they key
and what a captor can do.

### Shape A: one working key, a hash chain, and an anchored head

- **Form:** `KC74` as restated. `link_i = SHAKE256(g-log-link ‖ i ‖ link_{i-1} ‖ c_i)`,
  read to 64 B. `c_i` is entry i sealed by the duplex under one working key W,
  with `(record, i, link_{i-1})` in its context. The head is `(n, link_n)`.
- **Costs:** one SHAKE256 call and one duplex seal per entry, plus 16 B of tag
  and 64 B of link. One key held. This is the cheapest shape.
- **Forbids:** an undetected change in the middle, for a verifier that holds W
  or a head. It does not forbid a captor holding W from rewriting the entire
  record, past and future, consistently, or from cutting the tail. Every
  property beyond rewrite-by-a-non-holder rests on the outside head. The
  hardened canonical ruling (`:605`, `:612`) does not want that.

### Shape B: a forward-secure sealed chain, with an aggregate whose tags are never kept

- **Form:** the record holds an evolving secret `A_i`. At entry i, three keys
  are derived from `A_i` under separate `DeriveUse` arms, each one SHAKE256
  call at 24 rounds:

  | key | use |
  |---|---|
  | `K_i` | seals entry i |
  | `M_i` | computes entry i's aggregate mac |
  | `A_{i+1}` | the next secret |

  At each entry:
  - `c_i` = the duplex seal of entry i under `K_i`, with context
    `(record, i, link_{i-1})`, giving a 16 B tag that is stored;
  - `link_i` = as in A;
  - `t_i` = the duplex tag under `M_i` over `(i, link_i)`. It is **never
    stored**;
  - `μ_i = SHAKE256(g-log-agg ‖ μ_{i-1} ‖ t_i)`, read to 16 B, and only `μ_n`
    is kept;
  - `A_i`, `K_i`, `M_i` and `t_i` are erased.

  `A_1` is a leaf the ceremony derives from the root (`KC82`, E216). ⚑ *2026-11-22: `A_1` is a `Ratchet` from the ceremony's root `Node` by `derive-ratchet`, and under C4 a leaf never derives (§7 item 2).* A
  verifier holding `A_1` rederives every key, checks every seal, refolds
  `μ`, and compares the result with `μ_n` and with any outside head. Schneier
  and Kelsey give the per-entry derived encryption key (SCHNEIERKELSEY99,
  steps 1 to 8, with :366 the key step), and Ma and Tsudik give the
  aggregate with its macs erased. The two run under separate keys, as FssAgg
  runs A and B (MATSUDIK08:513-560). How often the key steps is a parameter,
  as UPD is (MATSUDIK08:496-500). The canonical value is one step per entry.
- **Costs:** per entry, three SHAKE256 calls, one duplex seal and one duplex
  tag, against A's one and one, all `unmeasured`. ⚑ *2026-11-22: the three counted derivations alone; the form above also makes the link and the fold, five SHAKE256 calls. Under the `Ratchet` it is four derivations and two digests (§7 item 4).* Stored: 64 B of link and
  16 B of seal tag per entry, 16 B of `μ`, and one 32 B secret, against
  requirement 5's floor. Verifying from `A_1` replays every step. Erasure must
  be real: the secret lives in registers (`KC62`) and is persisted only sealed
  under a custody key (`KC81`). Flash erasure and the missing sync crossing
  (`:682`) are a stated limit. ⚑ *2026-11-22: a `Ratchet`'s bytes are ω `Bytes` in the heap, kept there after the step until `KC18`'s shred lands; what each rung holds is §7 item 2, and the persisted state's conditions are §7 item 5.*
- **Forbids:**
  - a captor at time t reading any entry before t, or rewriting one so that
    it verifies;
  - a captor cutting the tail to any j < t, because `μ_j` needs `M_j`, which
    is erased (MATSUDIK08:588-591).

  It does not forbid entries after t, a fresh genesis, a restore of the whole
  device image (`:591`), or a fork. Those need the outside head, as FD-108
  finds for every construction.

### Shape C: one keyed duplex session over the whole record, ratcheted after each entry

- **Form:** the record is one long duplex session. Each entry is absorbed and
  sealed in turn, and after each entry the state is ratcheted: rate bits
  overwritten with zero, then a permutation call. A captured state then cannot
  be run backwards to earlier states, because the permutation is invertible
  only given the bits the ratchet overwrote. This form is **from memory and
  unpinned** (Strobe's `RATCHET`, Xoodyak's `Ratchet`). FD-108 does not cover
  it.
- **Costs:** one 200 B state resident (`K44`'s figure). One duplex call per
  entry plus one per ratchet. No separate aggregate is needed, since the final
  tag covers the whole stream. `K44`'s finding applies: a snapshot of the
  state is key material.
- **Forbids:** the same pre-capture rewrite and truncation as B, if the
  ratchet's claim holds. It also forbids checking one entry without replaying
  from the start, and it rests on an unpinned property and on a reordered use
  of the duplex that no publication cited here holds. Under `:621` it owes
  evidence before it can be chosen.

### Shape D: a Merkle log over `K6`, with consistency proofs

- **Form:** entries are leaves of `K6`'s tree. The head is the root at size n.
  An outside holder of an earlier head asks for a consistency proof of
  ceil(log2 n) + 1 nodes (RFC9162:529).
- **Costs:** about log2 n hashes per append, plus proof traffic. It needs
  `K6`, which is blocked on `:693` alone (`:692` ruled, CP-51), and auditors with gossip
  (RFC9162:215-216).
- **Forbids:** an undetected fork or rollback, for any holder of an earlier
  head, at proof size logarithmic in n where a chain needs a replay of n − m
  links. It adds nothing against a captor of a single device, and needs B's
  keying for that. Its gain is checking at scale across remote holders. That
  is `K42`'s witnessed log (`K42.md:364-367`). A custody record, one stall's
  grants and ceremonies, is a small record compared among a few T1 copies.
  How small is `unmeasured`.

**The tree does not settle the shape.** `:612` settles that the record is
anchored outside, sealed and append-only, and `:639` settles the machine. No
settled document decides between one key and an evolving one, and the
evolving key is exactly the open call at `:684`.

## 5. The call

- **Chosen, conditional on N1: Shape B, with the head form shared by A and D.** ⚑ *2026-11-22: N1 is answered (b), so Shape B is chosen without the condition, in `E216`'s form (§7).*
  The reasons:
  - It is the only shape, of those pinned, that gives truncation evidence
    with no outside party (FD-108). The ruling puts prevention first and asks
    canonical to be the most hardened (`:605`, `:612`). Under B a captor who
    runs code on the stall can cut or rewrite nothing written before the
    capture, where under A the captor holds the whole record.
  - The step period stays configurable, as `:612` asks the response to be. A
    profile that picks a period of "never" gets Shape A, so A is B's weakest
    setting and needs no second construction.
  - C rests on an unpinned property, and D's gain belongs to `K42`'s owed
    witnessed log. D also waits on `K6`.
  - The head `(n, link_n)` is one form, so an outside holder, a T1 copy or a
    later tree checks it the same way under every shape.
- **If N1 rules no serial edge, `:684` (a):** Shape A, and the canonical
  record's only defence beyond rewrite-by-a-non-holder is the T1 anchor. This
  design then records the captor's full rewrite as a named limit, not a gap. ⚑ *2026-11-22: the ruling took (b). Shape A remains the record's setting under a profile that names no serial edge (`docs/arcs/parts/crypto-primitives-K35.md:575-577`), with this limit.*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| N1 | Does the record's key step serially, each entry's key derived one-way from the last and the last erased? | **NEEDS-AUTHOR** ⚑ *2026-11-22: RESOLVED, ruled (b) at `records/author-calls.md:684`* | Carried by `records/author-calls.md:684`. See below |
| 2 | What enters an entry, who appends, and how append-only is typed | DEFERRED (`key-custody/KC74`) | `:612`. The primitive takes an opaque entry body |
| 3 | Where heads are held, and by how many independent writers | DEFERRED (`key-custody/KC74`) | `:612`, T1; KS-60 finds one device has none |
| 4 | What a break triggers | RESOLVED: not this row's | `:612`, profile-set, with full handling canonical, run by `KC82`'s step 2. The primitive returns `intact`, `broken at i`, `short of head` or `fork at i` and decides nothing |
| 5 | Which hash, which keyed mode, which round counts | RESOLVED | `:639`, `:670`, `:673`. Links, the aggregate fold and key steps use SHAKE256 at 24 rounds; the seal and `t_i` use the 12-round duplex |
| 6 | Tag length | RESOLVED, 16 B | `:637`'s application names *"the record"* at 16, the session's reading, open to veto; E212 carries it in the type |
| 7 | Link length | RESOLVED, 64 B | A head is a commitment its writer could otherwise collide before anchoring, and `:638` puts collision on the 64 B length (SHAKE256 at capacity 512, `:670`) |
| 8 | No user in an entry or the module | RESOLVED | requirement 6, E219's check |
| 9 | Each output indexed by key binding and use | RESOLVED | requirement 8, E214. The position enters the context. The accepted case's gate row waits on GAP-29's lowering |
| 10 | Separate keys for the stored seal tag and the folded mac | RESOLVED as the shape, with evidence owed | MATSUDIK08:720-723 shows the folded tags must never be exposed; FssAgg's A and B, and Schneier-Kelsey's per-entry key, are the precedent. The arrangement owes its evidence under `:621`, which the research below supplies |
| 11 | The duplex construction itself | DEFERRED (`crypto-primitives/K19`) | `open`, `unminted`. Shape B's seal and tag wait on it ⚑ *2026-11-22: `E244`, SPEC `audited`; the seal is its step 4 and the tag its step 3 (§7 item 4)* |
| 12 | The nonce under a key used once | DEFERRED (`crypto-primitives/K30`) | each `K_i` and `M_i` keys one call, so the nonce is fixed per key; `K30`'s design holds the site |
| 13 | The head and the step secret as linear values with a kept constructor | DEFERRED (E206) | the same carriers E206's SPEC waits on through `:675`: PRB-113, GAP-28, PRB-112 ⚑ *2026-11-22: the step secret is answered by `Ratchet`, linear by `E242`, its constructors kept once `N54` lands (§7 item 2)* |
| 14 | Erasure on storage, and a restored device image | DEFERRED (`key-custody/KC47`) | `:591`, a named limit at rung 1; `:682`, no sync crossing |
| 15 | Log-size consistency proofs among remote holders | DEFERRED (`crypto-primitives/K6`) | blocked on `:693` alone, `:692` ruled (c) (CP-51). `K42`'s owed witnessed-log row is the consumer, and that row is not opened |
| 16 | The ratcheted session, Shape C | not chosen | unpinned. Research owed below |

### NEEDS-AUTHOR

**N1. Does the audit record's key step forward with each entry?** Each
entry's keys would be derived one-way from the last secret, and the last secret
erased, so that whoever captures the device cannot read, rewrite or cut off
anything written before the capture. The alternative is that the record runs
under one working key, whose captor can rewrite all of it.

- **In plain words.** With one key, a person who steals the running device
  holds the key to the whole record and can rewrite it all, so only copies held
  elsewhere would catch the change. With a key that steps forward and forgets
  the old one, the thief gets only today's key and can neither fake nor delete
  yesterday's entries. Today's entries stay unprotected either way. The price
  is about three extra hash calls per entry, and a record that can no longer
  rederive an old key once it has stepped past it. ⚑ *2026-11-22: five SHAKE256 calls and one duplex tag more than Shape A per entry (§7 item 4).*
- **Where it is already asked.** This is `records/author-calls.md:684`
  (*"Whether any edge of the key derivation tree is serial"*) with a second
  consumer. That row names boot stages as the first candidate and gives no
  recommendation. E216's tree is parallel, and its leaves do not derive
  (`docs/elements/catalog.md:665`), so a stepping record key is either a
  serial edge inside that tree, `:684` (b), or nothing.
- **Options.**
  - (a) No serial edge: the record runs under one working key, Shape A.
  - (b) A serial edge where a profile names one, with the audit record named
    beside boot stages, Shape B. The canonical profile steps every entry,
    and a profile may step less often.
- **The session's reading, which does not answer it:** (b) is what `:612`'s
  *"getting to a broken record being really hard"* and `:605`'s *"canonical is
  going to go most hardened"* point to, and FD-108 finds no other construction
  that resists tail truncation without an outside party.
- **Owed, not written here:** `:684`'s cell should name `crypto-primitives/K63`
  as a second consumer. That cell is outside this run's write surface. ⚑ *2026-11-22: the cell names it.*

## 6. The mint packet

Not executable until N1 rules. If it rules (a), the element below drops the
step and the aggregate, which shrinks the size estimate. ⚑ *2026-11-22: N1 ruled (b). The catalog row, the ledger row and the size are restated in §7 item 6, and the packet executes after a DESIGN audit.*

- **Elements:** one. The link, the seal frame, the key step, the aggregate and
  the head constrain each other. The aggregate's keys come from the step, the
  head carries the link, and the separation at question 10 runs across all of
  them. Splitting them would leave an element whose security claim lives in
  another element.
- **Band:** `UNASSIGNED`. The arc holds no reserved block, so the mint takes
  the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The audit record's chain: a captor of the record's holder can neither read, rewrite nor cut off any entry sealed before the capture without the record failing to verify, and a head held outside it catches a whole record replaced or forked.** Each entry i is sealed by the 12-round duplex under K_i with (record, i, link_{i-1}) in its context and a 16-byte tag; link_i is SHAKE256 of g-log-link, i, link_{i-1} and the sealed entry, read to 64 bytes; K_i, M_i and A_{i+1} are three d-log derivations from A_i at 24 rounds, with A_i erased after each step, every entry in the canonical profile; the mac t_i under M_i is folded into a 16-byte aggregate by SHAKE256 and never stored. verify from A_1 returns intact, broken at i, short of head or fork at i; extends checks a record against a head (n, link_n) with no key. Named limits: entries after capture, total deletion and a fresh genesis, a restored device image, and erasure on storage. | primitive | OURS | Not built | Schneier and Kelsey, SCHNEIERKELSEY99 steps 1-8; Ma and Tsudik FssAgg, MATSUDIK08 §4; RFC 9162 §2.1 for the head; FD-108 | SH |`
- **Ledger row:**
  `| E<NN> | audit-chain | design | the audit record's chain: entry frame, g-log-link, d-log step of seal, mac and next, the unkept-tag aggregate, the head and extends, verify to intact, broken, short or fork; the key-step period a parameter | E206, E207, E212, E214, E216, K19, K30, E219 | SH |`
- **Size:**
  - `lib/crypto/record.chiral`, about 90 lines: the head, the step secret and
    the entry records at about 20, `append` at about 25, `verify` and
    `extends` at about 30, and the verdict sum at about 10. Scaled from
    `K50`'s 70 lines for `commit.chiral`
    (`docs/arcs/parts/crypto-primitives-K50.md:336-339`).
  - E207 gains two arms: `g-log-link` in `DigestUse` and `d-log` with a
    three-arm field in `DeriveUse`. That is a revisit of an audited SPEC, of
    about 15 lines on E207's own encoding table. ⚑ *2026-11-22: three arms, `g-log-link`, `g-log-agg` and `d-log` over a three-arm field of start, seal key and mac key; the next secret is `d-ratchet rs-next` (§7 item 3).*
  - The judge is about 150 lines, with six fixtures of about 20: a rewrite
    mid-record, a tail cut to j < t, a fresh genesis against a head, a fork
    against a head, a stored `t_i` that must not exist, and a step skipped.
    These follow `K50`'s basis (`:339-342`).
  - One `run_phase` line, its number the suite owner's.
  - All figures are `unmeasured`.
- **Research owed:** a `research` run, one FD row, for:
  - the 2009 ACM TOS version of Ma-Tsudik and its immutable FssAgg;
  - Bellare-Yee and Itkis on forward-secure MACs;
  - the evidence `:621` asks for an aggregate whose mac key is separate from a
    stored seal tag;
  - the duplex ratchet behind Shape C (Strobe, Xoodyak);
  - a pinned witness-cosigning or gossip specification for D.

  Each item is unpinned or not read today (FD-108 §6, *"Did not settle"*).
  No `KG` row holds it yet. Opening one is the arc's to do, and this run
  does not edit the arc.
- **Owed and not written by this run:**
  - a bank for the tamper-evident record (§2);
  - `:684`'s cell naming this row; ⚑ *2026-11-22: done*
  - `KC74`'s cell naming E<NN> as its construction once minted;
  - `KC82`'s RQ2 marked answered by FD-108.
- **Related:** [[arcs/key-custody-arc]] (`KC74`, `KC82`, `KC47`, `KC62`,
  `KC81`), [[records/findings]] FD-108, [[records/author-calls]] `:612`,
  `:637`, `:639`, `:684`, `docs/arcs/parts/crypto-primitives-K35.md`,
  `docs/arcs/parts/crypto-primitives-K42.md`,
  `docs/arcs/parts/crypto-primitives-K6.md`.

Every `E#` named here is minted. `K19`, `K30` and `K6` are existing roster
rows. The witnessed log is `K42`'s owed row, and the research has no `KG`
row yet, both as stated above.

## 7. Revisit, 2026-11-22: against `K35` §8 and §9 (CP-100)

The trigger is `docs/arcs/parts/crypto-primitives-K35.md` §8 (`:471-697`),
which designs the serial edge as `(data Ratchet ((i KeyIx)) (rk (rb Bytes) (1 rl RTok)))`
with the one call `(ratchet r x work go)`, and its DESIGN re-audit §9
(`:699-781`), PASS after 19 fixes. `E216`'s SPEC carries both and is `audited`
(`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:6`).
`docs/arcs/parts/crypto-primitives-K35.md:596-615` names the changes this
design owes, and `docs/arcs/parts/crypto-primitives-K35.md:762-764` adds the
fifth. Shape B stands. Five details move.

1. **N1 is answered.** `records/author-calls.md:684` is `ruled`, 2026-10-14,
   option (b), which the row states as serial edges where a profile names
   them, *"boot stages first, and `K63`'s audit record stepping per entry"*,
   offered as a named operation a program calls. N1 was that row read for this consumer (`:304-322`), so
   the row rules it. Shape B is chosen without the condition at `:265`. The
   canonical profile steps every entry. A profile that names no serial edge
   gets this record at its weakest setting, Shape A
   (`docs/arcs/parts/crypto-primitives-K35.md:575-577`). No profile can name
   either yet: the guarantees clause, the canonical profile and conformance
   subtyping are `KC82`'s U1 to U3, unrostered
   (`docs/arcs/parts/crypto-primitives-K35.md:566-573`). The design's status
   moves from `blocked` to `draft`. The build waits on item 5's seam, and a
   waiting build is no block on the design.

2. **The step is `E216`'s `Ratchet`.** The four changes of
   `docs/arcs/parts/crypto-primitives-K35.md:601-615`, worked:

   | Shape B at `:178-198` | under `E216` |
   |---|---|
   | the evolving secret `A_i` | a `(Ratchet i)`, linear by `E242` through its `RTok` field (`docs/arcs/parts/crypto-primitives-K35.md:504-509`) |
   | `A_{i+1}` derived from `A_i` | the successor `ratchet` hands to `go`, under `d-ratchet rs-next` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:270-276`) |
   | `K_i` and `M_i` derived from `A_i` | two leaves of the step's `Node`, which `ratchet` derives under `d-ratchet rs-node` and hands to `work`; each leaf by `derive-key` under this design's own arm (item 3) |
   | `A_1`, "a leaf" (`:198`) | a `Ratchet` from the ceremony's root `Node` by `derive-ratchet` under this record's arm; under C4 a leaf never derives (`docs/arcs/parts/crypto-primitives-K35.md:217`) |
   | erase `A_i`, `K_i`, `M_i`, `t_i` | `ratchet` consumes `A_i`; the step's `Node` and leaves cannot be named in `go`'s scope; zeroing is custody's (the rung table below) |
   | a step period above one entry | one `work` covering several entries (`docs/arcs/parts/crypto-primitives-K35.md:614-615`) |

   - **One append.** `(ratchet a x work go)`. `work` receives the step's
     `Node` under a fresh brand. It derives `K_i` and `M_i`, seals entry i,
     makes `link_i`, makes `t_i` and folds it into `μ_i`. It returns `S`, a
     record of three `Bytes` fields, the sealed entry, `link_i` and `μ_i`.
     That record holds no arrow, so the closure the re-audit found
     (`docs/arcs/parts/crypto-primitives-K35.md:543`, probes x2 and x3) has no
     field to ride in, and `t_i` has none either. `go` receives the successor
     and `S`, persists both (item 5), and steps again on the next entry. The
     whole writer runs as a loop inside `go`, since a chain cannot leave `go`
     (`docs/arcs/parts/crypto-primitives-K35.md:525`), and stops only by
     `ratchet-end`.
   - **`x` is empty.** FARFREKEY:78's next state takes no context, and
     whether Bellare and Yee's proof covers a step with one is `K35-R2`'s to
     read (`docs/arcs/parts/crypto-primitives-K35.md:634`). The position
     already enters the seal's metadata and the mac's input, which is where
     requirement 8 puts it (`:32-35`). An empty `x` keeps this record on the
     published step and off that open question.
   - **What each rung holds**, from
     `docs/arcs/parts/crypto-primitives-K35.md:545-563`:

     | rung | holds for this record | carried by |
     |---|---|---|
     | the program | `A_i` cannot be used after the step, and a dropped chain fails to load | `E242`; the brand. Against a second module that cases `rk`, only once `N54` and `E331` land: today probe x1 copies a parent and steps it twice (`docs/arcs/parts/crypto-primitives-K35.md:509`) |
     | the derivation | `A_j` for `j < t` is infeasible to derive from `A_t` (FARFREKEY:184-188) | the proof unpinned, `K35-R2` |
     | the memory | nothing. `rb` is ω `Bytes` in the heap and stays after the step | `key-custody/KC18`, `custody-executes/CU4` |

     §4's *"a captor at time t reading any entry before t"* (`:214-215`)
     holds against a captor who runs code once all three rows hold, and
     against one who reads memory only once `KC18` and `CU4` land. Shape B's
     claim that the secret lives in registers (`:210`) is restated by the
     memory row.
   - **The chain's start bounds it.** A chain is one-way only below its
     start (`docs/arcs/parts/crypto-primitives-K35.md:563`). This record's
     start is the ceremony's root, whole only inside a ceremony
     (`records/author-calls.md:599`), so a party who can run the ceremony
     re-derives every key and can rewrite the whole record. A consequence for
     `KC74`: `A_1` never rests on the device outside a ceremony, so the keyed
     verify, which alone reads the seals and `μ`, runs inside one. An
     unattended check at `KC82`'s step 2 reads the keyless part: the links,
     `extends` against a held head, and the position against the sealed state
     (item 5).

3. **The labels.** `docs/elements/specs/E207-domain-separator-SPEC.md:96-108`
   holds thirteen arms and eighteen strings. Of this design's labels, two
   exist there and three are owed:

   | use | arm | in `E207` | bytes |
   |---|---|---|---|
   | the step's `Node` | `d-ratchet rs-node` | yes, `0x46` (`:459`) | `70 2 1 0 0` |
   | the successor, `A_{i+1}` | `d-ratchet rs-next` | yes, `0x46` (`:459`) | `70 2 1 0 1` |
   | the chain's start from the ceremony's root | `d-log lk-start` | **owed** | `T 2 1 0 0` |
   | `K_i`, the seal key | `d-log lk-seal` | **owed** | `T 2 1 0 1` |
   | `M_i`, the mac key | `d-log lk-mac` | **owed** | `T 2 1 0 2` |
   | `link_i`, 64 B | `g-log-link` | **owed** | `T' 2 2 0` |
   | `μ_i`, 16 B | `g-log-agg` | **owed** | `T'' 1 128` |
   | the seal of entry i | `x-seal t128` | yes, `0x80` (`:338`) | `128 1 128` |
   | `t_i` | `x-tag t128` | yes, `0x81` (`:97`, `:107`) | `129 1 128` |

   - `d-log (k LogKey)` is one `DeriveUse` arm over a closed three-arm sum,
     `lk-start` 0, `lk-seal` 1, `lk-mac` 2, at `L` = 256, encoded as
     `d-ratchet`'s `RStep` is (`:469-470`). The arm at `:357-359` named a
     three-arm field whose third arm was the next secret, which is now
     `d-ratchet rs-next`. The start takes its place: `derive-ratchet` needs a
     label of its own under the ceremony's root, and one tree holds one kind
     per label (`docs/arcs/parts/crypto-primitives-K35.md:581`, probe x4).
     Each `F` value is a label of one kind, `lk-start` a `Ratchet` and the
     other two a `Key`, and the two kinds come from different parents, so the
     cross-kind pin reads them apart
     (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:353`).
     `T` is the next free `DeriveUse` tag when `E207` takes the arm: `0x47`
     today, which no design, SPEC or record claims (grep of `docs/`,
     `records/`, `.planning/`, 2026-11-22). 67 stays held for `d-stage s`.
   - `g-log-link` and `g-log-agg` are `DigestUse` arms at 512 and 128.
     `crypto-primitives/K6` claims `0x02` to `0x04` for its three
     (`docs/elements/specs/E207-domain-separator-SPEC.md:233-235`), and tags
     go in the order rows mint (`:253-256`), so `T'` and `T''` are the next
     two free at mint, `0x05` and `0x06` if `K6` lands first. §6's list at
     `:357-359` left out `g-log-agg`, which the fold at `:194` uses.
   - Strings after: `DigestUse` 4, `DeriveUse` 12, `DuplexUse` 7, 23 in all.
     The three new tags are each held by one arm, so the code stays
     prefix-free, and the longest string stays 5 B under the 98 B context.
     `E207`'s G1, G3, G4 and N2 rerun at that count. The `L` values join
     `E212`'s site table
     (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:124-130`).

4. **The digest and the seal against what `E206` and `E244` export.**
   - `link_i` is `E206`'s `digest` under `g-log-link` over `enc(i)`,
     `link_{i-1}` and the sealed entry, in that order, read to
     `digest-bits` 512, 64 B (`docs/elements/specs/E206-keccak-sponge-SPEC.md:152-156`,
     `:357`). The two fixed-width fields come first and the one variable field
     last, so the input is injective. Unkeyed, so `extends` checks it with no
     key, as `:348` states.
   - `μ_i` is `digest` under `g-log-agg` over `μ_{i-1}` and `t_i`, 16 B. `μ_0`
     is the record's genesis commitment, 16 zero bytes absorbed after the
     label.
   - Every derivation is `E206`'s `derive`, key-free over `Bytes`, 32 B at
     every `DeriveUse` arm (`docs/elements/specs/E206-keccak-sponge-SPEC.md:604-606`),
     reached only through `keyix`. `derive` holds no 32 B parent in its type
     (`docs/elements/specs/E206-keccak-sponge-SPEC.md:613`), and this record
     shares `E216`'s wait on that.
   - The seal is `E244`'s `seal` under `K_i` at `x-seal t128`, giving
     `(DuplexOut j (x-seal t128))` with a 16 B tag
     (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:709-713`),
     with `(record, i, link_{i-1})` as its metadata. `seal` is `E244` step 4,
     which waits on `K30`, `records/author-calls.md:738` and `:831`
     (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:195-209`).
     Each `K_i` keys one session, so the nonce is `K30`'s fixed per key
     (question 12).
   - `t_i` is `E244`'s `tag` under `M_i` at `x-tag t128` over `enc(i)` and
     `link_i`, 16 B, tokenless, step 3
     (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-180`).
     `work` folds it through `wire-bytes` of `duplex-out-wire`
     (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:161`;
     `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:720-721`)
     and never returns it.
   - **The cost.** `:206` counted the three derivations and left out the
     link and the fold. Per entry under the `Ratchet`: four `derive` calls
     (step node, successor, `K_i`, `M_i`), one derivation more than Shape B's
     three, which C4 buys (`docs/arcs/parts/crypto-primitives-K35.md:610-611`);
     two `digest` calls; one duplex seal; one duplex tag. Against Shape A's
     one `digest` and one seal, that is five SHAKE256 calls and one tag more.
     All `unmeasured`.
   - The §2 rows the trigger reaches read today: `E206` SPEC `audited`
     (`docs/elements/specs/E206-keccak-sponge-SPEC.md:784-908`); `E207` SPEC
     `audited`; `K19` is `E244`, SPEC `audited`; `E214` SPEC `audited`;
     `E216` SPEC `audited`.

5. **The opener and the persisted state.** The record runs outside the
   ceremony that started it. `with-root`'s callback ends before the ceremony
   does (`docs/arcs/parts/crypto-primitives-K35.md:607`), and the chain lives
   inside `go`, so no process carries `A_1` past the ceremony. The writer's
   state therefore crosses custody twice: each step's successor leaves to
   custody, sealed under a custody key (`KC81`, `:210-211`), and each restart
   opens the current `A_i` from custody's bytes as a `Ratchet`. That pair is
   boot's image-boundary seam (`docs/arcs/parts/crypto-primitives-K35.md:589-595`),
   a byte exit `E214`'s census does not count, owed to `key-custody/KC17`
   (question 9) and `key-custody/KC81`
   (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:509-512`).
   This design adds no exit. What this consumer needs of the seam:
   - **The opener takes custody's sealed carrier.** A def in `keyix` from
     `Bytes` to a `Ratchet` is `E216`'s mutant MT13, and T13 refuses it
     (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:333-334`,
     `:366-368`). An opener that took bare bytes would open a chain outside
     any ceremony.
   - **The sealed state binds the position.** Sealed beside `A_{n+1}` sit
     `n`, `link_n` and `μ_n`. A record rolled back or cut alone, against a
     fresher sealed state, returns `short of head` at reopen. Without it a
     crash and a cut tail look alike (SCHNEIERKELSEY99:605-611), and the
     shutdown marker there (`:614-621`) is this binding's precedent.
   - **One write per step, whole or absent.** Entry, `μ` and sealed state
     land together, or a crash leaves the state ahead of the record. No sync
     crossing lowers today (`records/author-calls.md:682`), so this is a
     named limit until one does.
   - **An older sealed state is the flash-erasure limit, sharpened.** Each
     step's sealed state replaces the last. An older one still readable on
     storage, opened with the custody key that sealed it, reopens the chain
     at that position, and its reader forges or cuts every entry from there.
     The pre-capture claim holds for entries before the oldest sealed state
     still readable. Whether `KC81`'s sealing key steps with the chain or the
     limit stands is `KC81`'s design.
   - **The verifier needs no opener.** It re-derives `A_1` in its own
     ceremony from the same root (requirement 4;
     `docs/arcs/parts/crypto-primitives-K35.md:608-609`).

   The design is unblocked. Its build waits on this seam, on `E216` step 4,
   on `E244` steps 3 and 4, and on `E207` taking item 3's arms.

6. **The mint packet, restated.** §6's rows read:

   `| E<NN> | **The audit record's chain: a captor of the record's holder can neither read, rewrite nor cut off any entry sealed before the capture without the record failing a keyed verify, and a head held outside it catches a whole record replaced, rolled back or forked.** The record's secret is E216's Ratchet, started by derive-ratchet from the ceremony's root under d-log lk-start and stepped once per entry in the canonical profile by ratchet with an empty context; each step's Node derives K_i and M_i under d-log lk-seal and lk-mac. Entry i is sealed by E244's seal under K_i at x-seal t128 with (record, i, link_{i-1}) as metadata; link_i is E206's digest under g-log-link over i, link_{i-1} and the sealed entry, 64 bytes; t_i is E244's tag under M_i over i and link_i, folded by digest under g-log-agg into a 16-byte aggregate and never stored. The writer's state crosses custody sealed beside n, link_n and the aggregate. verify, inside a ceremony, returns intact, broken at i, short of head or fork at i; extends checks a record against a head (n, link_n) with no key. Named limits: entries after capture, total deletion and a fresh genesis, a rollback of record and state together, an older sealed state still readable, the ceremony's root reopened, and the parent's bytes in memory until custody's shred. | primitive | OURS | Not built | Schneier and Kelsey, SCHNEIERKELSEY99 steps 1-8; Ma and Tsudik FssAgg, MATSUDIK08 §4; Abdalla and Bellare's serial generator, FARFREKEY §1; RFC 9162 §2.1 for the head; FD-108 | SH |`

   `| E<NN> | audit-chain | design | the audit record's chain: entry frame, g-log-link and g-log-agg, d-log's three keys over E216's Ratchet, the unkept-tag aggregate, the sealed writer state with its position, the head and extends, verify to intact, broken, short or fork; the key-step period a parameter | E206, E207, E212, E214, E216, E242, E244, K30, E219 | SH |`

   - **Size.** `lib/crypto/record.chiral` stays about 90 lines, the step
     secret's record now `E216`'s. `E207` gains three arms and one field sum,
     about 20 lines on its table. The judge gains three fixtures to §6's six:
     the record cut alone against a fresher sealed state, `short of head` at
     reopen; a `work` whose `S` carries `t_i`, refused by `S`'s type; a chain
     started under `lk-seal`, red against the start's known answer. All
     `unmeasured`.

7. **The position sweep.** The record is an exposed position: whoever holds
   the store can truncate, reorder, rewrite or roll it back.
   [[banks/attack-position]] lists no shard for it, so the classes are read
   here from FD-108's pins and the pinned CWE view (`CVCWECSV`), and the bank
   owes the shard. Two attackers: **H**, a holder of the store with no key;
   **C**, a captor at time t, holding `A_t`, the custody key and the store.

   | class | CWE | H | C | held by |
   |---|---|---|---|---|
   | an entry rewritten | 345, 354 | detected: `link_i` and the seal break | before t: detected by the keyed verify; from t: undetected | construction; limit from t (SCHNEIERKELSEY99:105-109; CROSBY09:353-356) |
   | an entry dropped from the middle | 221 | detected: `link_{i+1}` names `link_i` | as above | construction |
   | entries reordered, or spliced from another record | 345, 294 | detected: `i` and `link_{i-1}` in the link input and the seal's metadata; each record's chain from its own start | as above | construction |
   | the tail cut by a party with no older copy | 221 | detected keyless against the sealed state's `n` or a held head | below t: detected by the keyed verify, since `μ_j` needs `M_j` (MATSUDIK08:588-591); C can reseal the state, so the keyless check misses it | construction for H; the keyed verify for C |
   | **the store rolled back to an older copy of itself** | 294 | detected only against a fresher sealed state or a later outside head | undetected: C reseals the state to match | limit: the outside head, `KC74` through T1. The older copy is a valid prefix with its own `μ_j`, which is the classic miss of every chain in FD-108's table |
   | record and sealed state rolled back together | 294 | undetected | undetected | limit, `records/author-calls.md:591`, `KC47` |
   | total deletion, or a fresh genesis | 221 | undetected by the chain | undetected | limit: a held head or a genesis commitment outside (MATSUDIK08:590-592) |
   | a fork shown to two verifiers | 345 | undetected by either alone | undetected | limit: heads compared, `K6` and `K42`'s owed witnessed log |
   | an older sealed state read off storage | 212, 226 | no key to open it | reopens the chain there | limit: item 5; `KC81` |
   | the ceremony's root reopened | 693 | | re-derives every key | limit: `docs/arcs/parts/crypto-primitives-K35.md:563` |
   | the parent's bytes read from memory after a step | 226 | | reads `A_i` until the shred | `KC18`, `CU4`; `E336`, `E360` by Shards 9 and 10 (`docs/arcs/parts/crypto-primitives-K35.md` §9 charter 6) |
   | a fold input stored, so anyone recomputes `μ` | 325 | recomputes `μ_j` after a cut (MATSUDIK08:720-723) | | construction: `S` has no field for `t_i`; fixture |
   | the verifier's read of untrusted frame bytes | | | | owed: a Shard 4 sweep at the frame decoder's SPEC |
   | the tag compare's timing | 208 | | | `E244`'s compare in source; emitted code `K54`'s, a limit |
   | the store grown without bound | 400, 779 | | | `KC74`: which events enter |

   Owed as research, beyond §6's list: whether any construction detects a
   rollback of the store with no outside party, which FD-108 does not settle.
   `KG6` (`docs/arcs/crypto-primitives-arc.md:1274`) is answered by FD-108 for
   rewrite and truncation and leaves rollback open.

**Prior art.** FD-108 (`records/findings.md:3870`) with SCHNEIERKELSEY99:366
for the step and :605-621 for the shutdown marker; MATSUDIK08:588-592 for
truncation and the start commitment, :720-723 for the exposed tags;
FARFREKEY:78, :184-188 for the serial generator, through `K35`. No new query
ran. Unpinned and owed: §6's five items, `K35-R2`, and the rollback question
above.

**Owed by other rows and files:**
- `E207`'s revisit for `d-ratchet`'s neighbours: `d-log (k LogKey)`,
  `g-log-link`, `g-log-agg` (item 3), at mint;
- `E212`'s site table rows for 512, 128 and 256 at those arms;
- `KC17`: the opener over custody's sealed carrier; `KC81`: the sealed state
  binding `n`, `link_n` and `μ_n`, written whole, and whether its key steps;
  `KC74` and `KC82`: the keyed verify inside a ceremony, the keyless check at
  step 2;
- a shard in [[banks/attack-position]] for a persisted record;
- a `KG` row for the rollback question;
- `E216`'s SPEC line naming this design's five changes as done.
