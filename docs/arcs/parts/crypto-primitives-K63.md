---
row: crypto-primitives/K63
arc: crypto-primitives
title: the audit record's chain. **The problem**: `key-custody/KC74` holds an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed under a working key with a 16-byte tag (`docs/arcs/key-custody-arc.md:498`), so a removed or altered entry shows. A chain detects a change inside it and not a truncation at its end or a whole record replaced, and an attacker who takes the working key can rewrite every entry after it. Candidates: a hash chain under `K4` anchored outside the record, which `KC74` already names (`KC82`'s RQ2), and assumes the anchor out of the attacker's reach; forward-secure sealing, each entry's key derived one-way from the last and the last erased, so a key taken today forges no earlier entry, Schneier and Kelsey's and Ma and Tsudik's, named and left unfetched at `records/findings.md:2808`, which assumes erasure is real; and a tree over the record (`K6`), whose root a witness holds and whose inclusion and consistency proofs `K42`'s transparency log shares, which assumes an honest witness or copies held by independent writers (T1). Requirement 6: an entry names a key, a capability or a ceremony and no user, and whether an entry names a person is `KC74`'s and the user model's. Requirement 8 indexes each entry's seal by the record and its position. Research owed: `KG6`
kind: primitive
origin: new
req: 2, 8; reads 6
status: audited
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
| the entry frame: position, previous link, sealed body ⚑ *2026-11-22, §9.1: the store holds the record's identity, then per entry a 2 B length and the sealed body; the position and both links are recomputed and never stored* | which events are entries: grant, revocation, ceremony, shred (`docs/arcs/key-custody-arc.md:498`) |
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
  16 B of seal tag per entry, 16 B of `μ`, and one 32 B secret, against ⚑ *2026-11-22, §9.1: no link is stored; per entry the store holds a 2 B length and the seal's output with its 16 B tag, and `μ` and the secret sit in the 128 B sealed state*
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
| 12 | The nonce under a key used once | DEFERRED (`crypto-primitives/K30`) | each `K_i` and `M_i` keys one call, so the nonce is fixed per key; `K30`'s design holds the site ⚑ *DESIGN audit 2026-11-22: `K30`'s site table holds no row for a key that seals once (`docs/arcs/parts/crypto-primitives-K30.md:264-269`), and `E244`'s `seal` and `open` take `K30`'s linear token (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:197-198`, `:67`), which `work`, an ω arrow, cannot capture (`docs/arcs/parts/crypto-primitives-K35.md:530-532`, probe m1). `M_i` keys `tag`, which is tokenless (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-178`). The site is owed to `K30`, with the entry `E244` offers for it (§8)* |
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
- **Catalog row:** ⚑ *DESIGN re-audit 2026-11-22: restated in place from §7 item 6 with every mark at `:598` and §10's, since `pack.py --mint` executes the first two `E<NN>` rows of this section and would otherwise mint the rows written before N1 ruled*
  `| E<NN> | **The audit record's chain: a captor of the record's holder can neither read, rewrite nor cut off any entry sealed before the capture without the record failing a keyed verify, and a head held outside it catches a whole record replaced, rolled back or forked.** The record's secret is E216's Ratchet, started by derive-ratchet from the ceremony's root under d-log lk-start with the record's identity as context and stepped once per entry in the canonical profile by ratchet with an empty context; each step's Node derives K_i and M_i under d-log lk-seal and lk-mac. Entry i is sealed by E244's seal under K_i at x-seal t128 with (record, i, link_{i-1}) as metadata; link_i is E206's digest under g-log-link over i, link_{i-1} and the sealed entry, 64 bytes; t_i is E244's tag under M_i over i and link_i, folded by digest under g-log-agg into a 16-byte aggregate and never stored. The writer's state crosses custody sealed beside n, link_n and the aggregate. The store is the record's 8-byte identity, then one frame per entry, a 2-byte little-endian length of at least the seal's minimum plus one and at most 4096 and the sealed entry, with no position, link or tag stored; the sealed state is 128 bytes and a head 80, both fixed. One total scan, log-scan, reads the store under an exact or a lower bound on n, with nine named refusals before any key, two in the keyed pass and three for the fixed layouts; the writer appends each frame before it replaces the sealed state, so a tail past the sealed n is reported with the record through n checked and is never read as an entry; one module writes and reads every layout. verify, inside a ceremony, returns intact, broken at i, short of head or fork at i; extends checks a record against a head (rid, n, link_n) with no key. Named limits: entries after capture, total deletion and a fresh genesis, a rollback of record and state together, an older sealed state still readable, the ceremony's root reopened, the parent's bytes in memory until custody's shred, the step's keys and the unkept tags in memory until wiped, and the state written before its frame on a power loss until a sync crossing lowers. | primitive | OURS | Not built | Schneier and Kelsey, SCHNEIERKELSEY99 steps 1-8; Ma and Tsudik FssAgg, MATSUDIK08 §4; Abdalla and Bellare's serial generator, FARFREKEY §1; RFC 9162 §2.1 for the head; FD-108 | SH |`
- **Ledger row:** ⚑ *DESIGN re-audit 2026-11-22: restated in place from §7 item 6 with the mark at `:600`, as the catalog row above*
  `| E<NN> | audit-chain | design | the audit record's chain: the store's header and entry frame with one width table, log-frame-put and log-scan with LogRefusal's eleven arms, the fixed sealed state and head with three, g-log-link and g-log-agg, d-log's three keys over E216's Ratchet, the unkept-tag aggregate, the sealed writer state with its position, replaced only after its frame lands, the head and extends, verify to intact, broken, short or fork; the key-step period a parameter | E84, E206, E207, E212, E214, E216, E242, E244, K30, E219 | SH |`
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
   | `A_1`, "a leaf" (`:198`) | a `Ratchet` from the ceremony's root `Node` by `derive-ratchet` under this record's arm; under C4 a leaf never derives (`docs/arcs/parts/crypto-primitives-K35.md:217`) ⚑ *DESIGN audit 2026-11-22: its context is the record's identity, the `record` the seal's metadata names. `derive-ratchet` takes a context (`docs/arcs/parts/crypto-primitives-K35.md:487`), and two records under one root, one label and one context would share one chain, so "each record's chain from its own start" (§7 item 7) holds only with it. Whether one ceremony root holds more than one record is `KC74`'s* |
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
     `ratchet-end`. ⚑ *DESIGN audit 2026-11-22: `S`'s type refuses a closure and does not refuse `t_i`. All three fields are `Bytes`, `t_i` reaches `Bytes` through `wire-bytes` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:161`), and `ratchet` is generic in `S` (`docs/arcs/parts/crypto-primitives-K35.md:488`), so a `work` that writes `t_i`'s bytes into the `μ` field, or appends them to the sealed entry, loads. What keeps `t_i` unstored is that the record module writes the one `work`, and the stored bytes' known answers convict a `work` that stores it. The sealed entry crosses the same way: `seal`'s output is indexed by `K_i`'s term, which `S` cannot name, so it reaches `S` through `wire-bytes` of `duplex-out-wire` as `t_i` does.*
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
     | the memory | nothing. `rb` is ω `Bytes` in the heap and stays after the step ⚑ *DESIGN audit 2026-11-22: so do the step's `Node`, `K_i`, `M_i`, and `t_i`'s bytes, which are plain `Bytes` in no key type. A captor who reads the heap reads `M_j` and `t_j` for every step whose cells still hold them, recomputes `μ_j` and cuts the tail to `j`. `KC18` reaches works that make a key whole; `t_i`'s bytes need the eager wipe of a live scope, `crypto-primitives/K68`'s and `CU4`'s (`docs/banks/attack-position.md:78`)* | `key-custody/KC18`, `custody-executes/CU4` |

     §4's *"a captor at time t reading any entry before t"* (`:214-215`)
     holds against a captor who runs code once all three rows hold, and
     against one who reads memory only once `KC18` and `CU4` land. Shape B's
     claim that the secret lives in registers (`:210`) is restated by the
     memory row. ⚑ *DESIGN audit 2026-11-22: against a memory reader the condition is `KC18`, `CU4` and the wipe of `t_i`'s bytes in `work`, by the memory row's mark.*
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
     (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:353`). ⚑ *DESIGN audit 2026-11-22: that pin, L2, shows the opposite: a `Key` and a `Ratchet` from one parent under one label and context load and are byte-equal, and the refusal waits on `E216`'s D3 carrier under `key-custody/KC100` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:126`). Read: the three `F` values differ, so no two of this design's labels collide; a `derive-key` under `d-log lk-start` from the ceremony's root, with the record's context, yields a `Key` equal to `A_1`, which `key-bytes` then reads out. That needs the root, so it sits inside the start limit (item 2), and it is refused once D3's carrier lands.*
     `T` is the next free `DeriveUse` tag when `E207` takes the arm: `0x47`
     today, which no design, SPEC or record claims (grep of `docs/`,
     `records/`, `.planning/`, 2026-11-22). 67 stays held for `d-stage s`.
   - `g-log-link` and `g-log-agg` are `DigestUse` arms at 512 and 128.
     `crypto-primitives/K6` claims `0x02` to `0x04` for its three
     (`docs/elements/specs/E207-domain-separator-SPEC.md:233-235`), and tags
     go in the order rows mint (`:253-256`), so `T'` and `T''` are the next
     two free at mint, `0x05` and `0x06` if `K6` lands first. §6's list at
     `:357-359` left out `g-log-agg`, which the fold at `:194` uses.
   - Strings after: `DigestUse` 4, `DeriveUse` 12, `DuplexUse` 7, 23 in all. ⚑ *DESIGN audit 2026-11-22: before `K6`'s six arms; with them, 26 after `K6`'s three `DigestUse` strings and its `DuplexUse` strings as `K6` mints them.*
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
     key, as `:348` states. ⚑ *DESIGN audit 2026-11-22: `enc(i)` is `E207`'s `left-encode` (`docs/elements/specs/E207-domain-separator-SPEC.md:99-101`), self-delimiting though variable in width, so the input stays injective with `link_{i-1}` at 64 B by its label after it. `link_0` was unstated: 64 zero bytes, as `μ_0` below. Unkeyed also means a holder with no key recomputes every link after an edit, so the links alone catch nothing keyless; a change shows against the sealed state's `link_n`, a held head, or the seals (item 7's marks).*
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
     (question 12). ⚑ *DESIGN audit 2026-11-22: `K30` holds no such site and `seal` takes a linear token `work` cannot capture (question 12's mark); the verifier's `open` under `K_i` meets the same. The metadata's `record` field comes first, so it is fixed-width or framed under `E207`'s rule.* ⚑ *2026-11-22, §9.1: fixed, the record's 8 B identity, then `left-encode(i)`, then `link_{i-1}`'s 64 B.*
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
   (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:509-512`). ⚑ *DESIGN audit 2026-11-22: who seals and when. The writer, inside `go`, at every step, by `KC81`'s sealing call, which reads `rb` and so lives in `keyix`. That call takes the successor at quantity 1 and hands it back beside the sealed carrier, or the in-process chain ends at every step and the writer reopens each time. The carrier names the record, so one record's state does not reopen another's store.*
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
     shutdown marker there (`:614-621`) is this binding's precedent. ⚑ *DESIGN audit 2026-11-22: the reopen check is equality. The record ends at the sealed `n` with its last link `link_n`, and a record longer than the sealed state fails as `fork at n+1`: an entry appended outside the writer, or an older sealed state written back over the current one with the record kept. `extends`, which accepts a longer record, is the check against an outside head and is the wrong check here.*
   - **One write per step, whole or absent.** Entry, `μ` and sealed state
     land together, or a crash leaves the state ahead of the record. No sync
     crossing lowers today (`records/author-calls.md:682`), so this is a
     named limit until one does. ⚑ *DESIGN re-audit 2026-11-22: the order is fixed, the frame first and the sealed state after it, so a crash leaves the store ahead of the state and never behind it, and the sealed `n` tells a crash from a cut (§10, finding 1). The limit narrows to a power loss that persists the state before the frame, which only a sync crossing orders.*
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

   `| E<NN> | **The audit record's chain: a captor of the record's holder can neither read, rewrite nor cut off any entry sealed before the capture without the record failing a keyed verify, and a head held outside it catches a whole record replaced, rolled back or forked.** The record's secret is E216's Ratchet, started by derive-ratchet from the ceremony's root under d-log lk-start and stepped once per entry in the canonical profile by ratchet with an empty context; each step's Node derives K_i and M_i under d-log lk-seal and lk-mac. Entry i is sealed by E244's seal under K_i at x-seal t128 with (record, i, link_{i-1}) as metadata; link_i is E206's digest under g-log-link over i, link_{i-1} and the sealed entry, 64 bytes; t_i is E244's tag under M_i over i and link_i, folded by digest under g-log-agg into a 16-byte aggregate and never stored. The writer's state crosses custody sealed beside n, link_n and the aggregate. verify, inside a ceremony, returns intact, broken at i, short of head or fork at i; extends checks a record against a head (n, link_n) with no key. Named limits: entries after capture, total deletion and a fresh genesis, a rollback of record and state together, an older sealed state still readable, the ceremony's root reopened, and the parent's bytes in memory until custody's shred. | primitive | OURS | Not built | Schneier and Kelsey, SCHNEIERKELSEY99 steps 1-8; Ma and Tsudik FssAgg, MATSUDIK08 §4; Abdalla and Bellare's serial generator, FARFREKEY §1; RFC 9162 §2.1 for the head; FD-108 | SH |` ⚑ *DESIGN audit 2026-11-22: "started by derive-ratchet from the ceremony's root under d-log lk-start" reads "with the record's identity as context"; "Named limits" adds "the step's keys and the unkept tags in memory until wiped" (item 2's memory row).* ⚑ *2026-11-22, §9: after "The writer's state crosses custody sealed beside n, link_n and the aggregate." the row reads "The store is the record's 8-byte identity, then one frame per entry, a 2-byte little-endian length of at least the seal's minimum plus one and at most 4096 and the sealed entry, with no position, link or tag stored; the sealed state is 128 bytes and a head 80, both fixed. One total scan, log-scan, reads the store under an exact or a lower bound on n before any key, with eleven named refusals and three for the fixed layouts; one module writes and reads every layout."* ⚑ *DESIGN re-audit 2026-11-22: two of the eleven are the keyed pass's (`lr-seal`, `lr-agg`), so "before any key" holds for nine; the row also gains the write order and the tail past n (§10, finding 1). The row as it mints, with every mark applied, is `:348`.*

   `| E<NN> | audit-chain | design | the audit record's chain: entry frame, g-log-link and g-log-agg, d-log's three keys over E216's Ratchet, the unkept-tag aggregate, the sealed writer state with its position, the head and extends, verify to intact, broken, short or fork; the key-step period a parameter | E206, E207, E212, E214, E216, E242, E244, K30, E219 | SH |` ⚑ *2026-11-22, §9: "entry frame" reads "the store's header and entry frame with one width table, log-frame-put and log-scan with LogRefusal's eleven arms, the fixed sealed state and head with three"; the dependency cell gains E84, the builder the writer appends through.* ⚑ *DESIGN re-audit 2026-11-22: the row as it mints is `:350`.*

   - **Size.** `lib/crypto/record.chiral` stays about 90 lines, the step
     secret's record now `E216`'s. `E207` gains three arms and one field sum,
     about 20 lines on its table. The judge gains three fixtures to §6's six:
     the record cut alone against a fresher sealed state, `short of head` at
     reopen; a `work` whose `S` carries `t_i`, refused by `S`'s type; a chain
     started under `lk-seal`, red against the start's known answer. All
     `unmeasured`. ⚑ *DESIGN audit 2026-11-22: the second fixture is §6's "a stored `t_i` that must not exist", and `S`'s type does not refuse it (item 2's mark): a mutant `work` that writes `t_i`'s bytes into the `μ` field loads and is red against the stored bytes' known answer. Two fixtures join: a record one entry longer than the sealed state, `fork at n+1` at reopen; and a start under one record's context checked against another's, red.* ⚑ *2026-11-22, §9.4: `record.chiral` gains the scan, the writer and the width table, about 60 lines, and the judge gains §9.4's frame rows and mutants, about 120 lines; all `unmeasured`.*

7. **The position sweep.** The record is an exposed position: whoever holds
   the store can truncate, reorder, rewrite or roll it back.
   [[banks/attack-position]] lists no shard for it, so the classes are read
   here from FD-108's pins and the pinned CWE view (`CVCWECSV`), and the bank
   owes the shard. Two attackers: **H**, a holder of the store with no key;
   **C**, a captor at time t, holding `A_t`, the custody key and the store.

   | class | CWE | H | C | held by |
   |---|---|---|---|---|
   | an entry rewritten | 345, 354 | detected: `link_i` and the seal break ⚑ *audit: the seal breaks under the keyed verify; keyless, the holder recomputes every link after `i`, so the change shows only against the sealed state's `link_n` at reopen or a held head* | before t: detected by the keyed verify; from t: undetected | construction; limit from t (SCHNEIERKELSEY99:105-109; CROSBY09:353-356) |
   | an entry dropped from the middle | 221 | detected: `link_{i+1}` names `link_i` ⚑ *audit: keyless, only as the row above: links renumbered and recomputed pass, and the drop shows against the sealed `n` and `link_n` or a held head; the keyed verify catches it at entry `i+1`, whose seal bound `i+1` and `link_i`* | as above | construction |
   | entries reordered, or spliced from another record | 345, 294 | detected: `i` and `link_{i-1}` in the link input and the seal's metadata; each record's chain from its own start ⚑ *audit: by the seals under the keyed verify, the metadata binding `record`, `i` and `link_{i-1}` and each record's keys from a start under its own context (item 2's mark); keyless, the link input holds no record and the holder recomputes it, so only the sealed `link_n` or a held head shows it* | as above | construction |
   | the tail cut by a party with no older copy | 221 | detected keyless against the sealed state's `n` or a held head | below t: detected by the keyed verify, since `μ_j` needs `M_j` (MATSUDIK08:588-591); C can reseal the state, so the keyless check misses it | construction for H; the keyed verify for C |
   | **the store rolled back to an older copy of itself** | 294 | detected only against a fresher sealed state or a later outside head | undetected: C reseals the state to match | limit: the outside head, `KC74` through T1. The older copy is a valid prefix with its own `μ_j`, which is the classic miss of every chain in FD-108's table |
   | record and sealed state rolled back together | 294 | undetected | undetected | limit, `records/author-calls.md:591`, `KC47` |
   | total deletion, or a fresh genesis | 221 | undetected by the chain | undetected | limit: a held head or a genesis commitment outside (MATSUDIK08:590-592) |
   | a fork shown to two verifiers | 345 | undetected by either alone | undetected | limit: heads compared, `K6` and `K42`'s owed witnessed log |
   | an older sealed state read off storage | 212, 226 | no key to open it | reopens the chain there | limit: item 5; `KC81` |
   | the ceremony's root reopened | 693 | | re-derives every key | limit: `docs/arcs/parts/crypto-primitives-K35.md:563` |
   | the parent's bytes read from memory after a step | 226 | | reads `A_i` until the shred ⚑ *audit: and the step's `Node`, `K_j`, `M_j` and `t_j` of every step whose cells still hold them, so a cut below t and a rewrite below t both open to a memory reader; the wipe of `t_j`'s plain `Bytes` is `K68`'s and `CU4`'s (`docs/banks/attack-position.md:78`)* | `KC18`, `CU4`; `E336`, `E360` by Shards 9 and 10 (`docs/arcs/parts/crypto-primitives-K35.md` §9 charter 6) |
   | a fold input stored, so anyone recomputes `μ` | 325 | recomputes `μ_j` after a cut (MATSUDIK08:720-723) | | construction: `S` has no field for `t_i`; fixture ⚑ *audit: gate, held by the one `work` the record module writes and the stored bytes' known answers; `S`'s `Bytes` fields admit `t_i`'s bytes (item 2's mark)* |
   | the verifier's read of untrusted frame bytes | | | | owed: a Shard 4 sweep at the frame decoder's SPEC ⚑ *audit: BLOCKS. The frame is this row's (§1's line table), and a sweep owed to a SPEC answers no class. The frame's layout, its widths, byte order, delimiting and ceiling, is unstated, and every Shard 4 class needs it (§8)* ⚑ *2026-11-22: answered in §9: the layouts at §9.1, `log-scan` and its refusals at §9.2, the Shard 4 table of 36 classes at §9.3* |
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

## 8. DESIGN audit, 2026-11-22

The whole design as it reads, lines 1 to 657, from
`python3 tools/pack/pack.py crypto-primitives/K63 --audit design`. No probe
ran: the one leak the brief asked to write, `t_i` inside `S`, is a fact of the
field types (`Bytes`, and `wire-bytes : (-> Wire Bytes)` at
`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:161`), and the
others were constructed on paper below.

**Verdict: FAIL, 17 fixes, one block on charter 6.** No author FLAG. The block
is a session item: the verifier's frame decoder is a parse position this row
designs, and its Shard 4 sweep is missing. Status stays `draft`; nothing mints.

### The charter

1. **Citation truth.** Read at their cites: `E216` SPEC `:126`, `:259-301`,
   `:305-373`, `:509-516`; `K35` `:471-697` and `:699-781`; `E207` SPEC
   `:93-108`, `:233-256`, `:338`, `:459`, `:469-470`; `E206` SPEC `:152-156`,
   `:357`, `:604-613`; `E244` SPEC `:67`, `:174-209`, `:709-721`; `E214` SPEC
   `:161`; `K30` `:264-269`, `:301-312`; `records/author-calls.md:591`,
   `:599`, `:612`, `:682`, `:684`; `docs/banks/attack-position.md:58-108`,
   `:326-354`, `:560-569`. Two false: `:497`'s "the cross-kind pin reads them
   apart", where `E216`'s L2 pins the two kinds byte-equal (fix 7); and
   question 12's "`K30`'s design holds the site", which `K30`'s table does not
   hold (fix 1). `0x47` is free: `DeriveUse` holds 64 to 70 with 67 held for
   `d-stage s` (`docs/elements/specs/E207-domain-separator-SPEC.md:106-108`),
   and a grep of `docs/` and `records/` finds `0x47` only in CP-100.
2. **Phantom feature.** None. No chain, link, aggregate or head in `lib/` or
   any SPEC; `Ratchet`, `digest`, `derive`, `seal`, `tag` and the labels are
   reused and cited.
3. **Shape honesty.** Four shapes, each a different holder and keying. C and D
   are set aside on stated grounds. Holds.
4. **Decision discipline.** N1 resolved on `:684`, ruled, and the canonical
   period on its words. Every DEFERRED names an existing row. No fork that is
   the author's was decided, and none left open has a proper answer the run
   could give. Question 12's deferral pointed at a site its target lacks
   (fix 1); the site is owed to `K30` and stays a wait.
5. **Mint packet.** One element holds: the step, the seal, the link, the fold
   and the sealed state constrain each other. Band `UNASSIGNED`, correct for an
   arc with none. Every `E#` in the ledger row is minted (`E206`, `E207`,
   `E212`, `E214`, `E216`, `E219`, `E242`, `E244`, `docs/elements/ledger.md:477-497`);
   `K30` is a roster row. The catalog row takes fix 12. The element states
   whole before its waits land: each wait is a named surface it calls.
6. **Position sweep.** BLOCKS on one row, `:631`. The entry frame is this
   row's (`:65`), the verifier reads it from a store the holder H writes, and
   that is Shard 4 (`docs/banks/attack-position.md:105-108`). "Owed at the
   SPEC" is none of the answers the bank admits
   (`docs/banks/attack-position.md:48-54`). The frame's layout is unstated:
   which fields a frame stores, their widths and byte order, how one frame
   ends, and the ceiling on a sealed body, which follows from `KC74`'s events.
   Every class from input validation to trailing data needs it, as the parcel
   decoder (`docs/banks/attack-position.md:326-354`) and the length-prefixed
   record (`:560-569`) show. Back to the session for the layout and the sweep,
   inline. The other rows were tested below.

### The brief, point by point

1. **The step.** `(ratchet a x work go)` admits the use: `work :
   (-> (0 j KeyIx) (=> (Node j) S))` closes over the entry, `i`, `link_{i-1}`
   and `μ_{i-1}` at ω, derives `K_i` and `M_i` by `derive-key`, and returns
   `S`; `go` takes the successor at quantity 1 (`docs/arcs/parts/crypto-primitives-K35.md:486-493`).
   Empty `x` is a zero-length `Bytes`. The parent cannot be captured into
   `work`, an ω arrow (probe m1's refusal), nor named after the step (u2, m1c),
   and x1's copy waits on `N54` as stated. Three defects. `S`'s `Bytes` fields
   take `t_i`'s bytes (fix 3). The memory rung left `t_i`, `K_i`, `M_i` and the
   step's `Node` unnamed, so a heap reader cuts and rewrites below t (fixes 4,
   5, 15). `seal`'s token cannot enter `work` (fix 1).
2. **The labels.** `d-log` over `LogKey` at `T 2 1 0 k`, `g-log-link` at
   `T' 2 2 0`, `g-log-agg` at `T'' 1 128`: three tags each held by one arm, all
   strings 4 or 5 B, so the code stays prefix-free and the context keeps 98 B.
   Every digest input has its fixed or self-delimiting fields first and one
   variable field last, with `enc(i)` read as `left-encode` (fix 9). The seal's
   metadata puts `record` first, which is framed or fixed (fix 2).
3. **The digest, the seal and the cost.** `digest` takes a label and one
   message and returns `digest-bits` bytes, `derive` 32 B over `Bytes`, `seal`
   and `tag` `DuplexOut` values at `x-seal t128` and `x-tag t128`. The count
   holds: `ratchet` makes two `derive` calls and `work` two, plus two `digest`
   calls, one seal and one tag; against Shape A's one `digest` and one seal,
   five SHAKE256 calls and one tag more. `link_0` was unstated (fix 9).
4. **The opener.** Resuming needs `A_{n+1}`, `n`, `link_n`, `μ_n` and the
   record's identity, and the sealed state carries the first four with the
   identity as fix 10 adds. Who seals and when was implicit; fix 10 states it
   and the linearity the sealing call owes. The reopen check is equality with
   the sealed head (fix 11).
5. **The sweep, each "detects" constructed.**
   - *Tail truncation.* H: shows at reopen against the sealed `n`; under the
     keyed verify the refold misses the stored `μ_n`. C below t: H cannot make
     `μ_j` without `M_j`. Holds, with fix 15's memory caveat.
   - *Deletion in the middle, reorder.* Keyless, H renumbers and recomputes
     every link, and only the sealed `link_n` or a held head shows it. Keyed,
     the seal of the next entry bound its position and `link_{i-1}`. The rows
     credited the links alone (fix 14).
   - *Splice of two histories.* The link input holds no record; the seal's
     metadata does, and each record's keys come from its own start once the
     start carries the record (fixes 6, 14). Two histories of one chain after
     a restore agree up to the fork, and a splice there is itself a valid
     history: row `:626`'s limit.
   - *Replay of an old sealed state.* Written back with the record kept: the
     record is longer than the state, `fork at n+1` under fix 11. With the
     record rolled back too: `:624`'s limit. Opened with its custody key:
     `:627`'s limit.
   - *A forged first entry.* Keyed, the seal under `K_1` fails; keyless, as a
     rewrite. A whole fresh record: `:625`'s limit.
   - *An entry appended by a holder of an old `A_j` alone.* It derives every
     key from `j` on, so the keyed verify passes it: entries after a capture,
     the limit every construction in FD-108 shares. Without the custody key it
     cannot reseal the state, so the writer's reopen shows it, under fix 11.
   - *The store rolled back alone.* Shows against the fresher sealed state;
     against C, who reseals, undetected. The stated miss stands.
   Two rows join the table:

   | class | CWE | H | C | held by |
   |---|---|---|---|---|
   | an entry appended outside the writer by a holder of an old `A_j` | 345 | detected at reopen: the record runs past the sealed `n`, `fork at n+1` | undetected: entries from j are after the capture | construction for the reopen (fix 11); limit from j |
   | an older sealed state written back over the current one, the record kept | 294 | detected at reopen: the record runs past the state's `n` | as the rollback row | construction for the reopen (fix 11) |

6. **Decision discipline.** As charter 4. A step period above one entry is a
   profile's: one `work` holds that many entries, so up to that many less one
   sit outside the record until the step, and a crash loses them. The design
   did not state it, and it is stated here.
7. **The mint packet and its waits.** One element. Its build waits on
   `key-custody/KC17` (the opener), `KC81` (the sealing call and the carrier),
   `E216` step 4, `E244` steps 3 and 4, `E207`'s three arms, and now `K30`'s
   site for a key that seals once, with `KC18`, `CU4` and `K68` for the memory
   rung. None of them changes what the element says, so it states before they
   land.

**Prior art.** FD-108's four pins as the design cites them; MATSUDIK08:720-723
for why the folded tags must never be exposed, which is what fixes 4 and 15
extend from storage to memory. No new query ran. Owed beyond §6 and §7: none
new.

**What the session owes before a re-audit:** the frame's layout and its Shard 4
table, inline, on the parcel decoder's and the length-prefixed record's
precedent.

**Owed by other files:**
- `docs/arcs/parts/crypto-primitives-K30.md:264-269`: a site row for a key
  derived for one seal, and `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:195-209`:
  the entry that seals and opens under it;
- `docs/arcs/key-custody-arc.md:528` (`KC81`): the sealing call takes the
  successor at quantity 1 and returns it, and the carrier names the record;
- `docs/arcs/key-custody-arc.md:498` (`KC74`): the record's identity, the
  start's context, and the ceiling on an entry;
- `docs/arcs/key-custody-arc.md:299` (`KC18`) and
  `docs/arcs/crypto-primitives-arc.md:1346` (`K68`): the step's keys and
  `t_i`'s bytes wiped in `work`;
- `docs/banks/attack-position.md:643`: the persisted record's shard, with this
  section's two rows.

## 9. The entry frame and its parser, 2026-11-22: §8's block

§8 failed the design on charter 6 (`docs/arcs/parts/crypto-primitives-K63.md:702-712`):
the verifier parses frames out of a store the holder H writes, and the
frame's layout was unstated. This section states every layout the record
parses, the parser as a total function, and the Shard 4 sweep. Three rules of
the tree decide it:

- **One encoding per value, exact length.** `shrednet/SN10` admits a parcel
  only at its exact length, with one encoding per field and zero padding, so
  two byte strings never decode to one value (`docs/banks/attack-position.md:333`,
  `:335`, `:346`).
- **Fixed fields first, lengths read and bounded before what they cover, and
  no value carried that the rest determines.** `shrednet/SN21`'s signpost puts
  its fixed fields first and its two lengths last, at most 10240 B, and does
  not carry the party digest *"since the key determines it"*
  (`docs/arcs/parts/shrednet-SN21.md:272`).
- **Little-endian.** The tree's frames use `pack-u16` and `unpack-u16`
  (`docs/arcs/parts/shrednet-SN10.md:242`, B1 and B3 at `:102-103`;
  `docs/arcs/parts/shrednet-SN21.md:272`); the prelude holds them and the
  32-bit pair and no 64-bit reader (`lib/prelude/prelude.chiral:101-104`).
  `docs/banks/wire.md` states no byte order of its own (grep for `endian` and
  `order`, 2026-11-22: no hit), and its output map lists `x-seal t128` with no
  wire line because the record is storage (`docs/banks/wire.md:876`).

### 9.1 The layouts

No field is optional. No byte names a version, a form, a profile, a step
period, a label, a tag width or a count. An 8 B field is two `unpack-u32`
words, the low word first, the high word below 2^31, so the value is below
2^63.

**The store.** One byte string, read and written whole by `KC74`'s holder.

| offset | field | width | encoding | admitted |
|---|---|---|---|---|
| 0 | `rid`, the record's identity: the header, the record's first frame | 8 B | u64, little-endian | equal to the identity the caller names, below 2^63 |
| 8 | frame 1, then each frame in order to frame n | 2 + `blen` B each | below | below |

The store ends at frame n's last byte. A record with no entry is its 8 B
header.

**Frame k**, at offset `o`:

| offset | field | width | encoding | admitted |
|---|---|---|---|---|
| `o` | `blen` | 2 B | u16, little-endian | `seal-min + 1 ≤ blen ≤ log-entry-limit` |
| `o + 2` | `body` | `blen` B | `E244`'s `seal` output at `x-seal t128` under `K_k`, through `duplex-out-wire` and `wire-bytes`: the sealed entry with its 16 B tag (§7 item 4) | read only by the keyed pass |

A frame ends at `o + 2 + blen`. The next frame starts there, or the store
ends there. No terminator, separator or padding exists.

**What the store does not hold, and why.** The position `k` is the frame's
order. `link_{k-1}` and `link_k` are `E206`'s digest over `left-encode(k)`,
the previous link and `body` (§7 item 4), recomputed by every reader from
`link_0`, 64 zero bytes. `t_k` is never stored (§4, `:192-193`) and `μ` sits
only in the sealed state. A stored link would be a second spelling of a value
the rest determines: every reader would owe a recompute and a compare, and a
reader that trusted the stored link would split from one that recomputed,
the two-readers class (row 20 below). §8 found that the links alone catch
nothing a keyless holder cannot recompute
(`docs/arcs/parts/crypto-primitives-K63.md:747-750`), so a stored link buys no
check. The rule is `SN21`'s at `docs/arcs/parts/shrednet-SN21.md:272`.

**The ceiling.** `KC74` names the events and no size for them
(`docs/arcs/key-custody-arc.md:498`). This design needs one and states it:
`log-entry-limit`, 4096 B on `blen`. The basis is that an entry names a key,
a capability or a ceremony (requirement 6, `docs/arcs/crypto-primitives-arc.md:142`),
each a fixed-width name; the figure is `unmeasured` against `KC74`'s events,
which no row lists with widths. It is owed by `KC74`, to confirm or lower. A
figure above 65535 needs a wider length field and revisits this layout.

**The minimum.** `seal-min` is `E244`'s receive exit's minimum at `x-seal t128`,
τ/8 = 16 B, and 32 B if `records/author-calls.md:738` takes option (a)
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:728-732`).
The record reads that one statement and restates no number. The extra byte
refuses an entry with no event; the writer refuses the same empty body by the
same predicate.

**The seal's metadata**, absorbed and never stored, which settles §7 item 4's
mark at `:536`: `rid`'s 8 B, then `left-encode(k)`, then `link_{k-1}`'s 64 B.
A fixed field, a self-delimiting field and a fixed field, so the metadata is
injective.

**The sealed state**, the plaintext inside `KC81`'s carrier, 128 B exactly:

| offset | field | width | encoding | admitted |
|---|---|---|---|---|
| 0 | `rid` | 8 B | u64, little-endian | equal to the caller's |
| 8 | `n` | 8 B | u64, little-endian | below 2^63 |
| 16 | `link_n` | 64 B | bytes | any |
| 80 | `μ_n` | 16 B | bytes | any |
| 96 | `A_{n+1}`'s `rb` | 32 B | bytes | any; 32 B at every `DeriveUse` arm (`docs/elements/specs/E206-keccak-sponge-SPEC.md:604-606`) |

The opener reads it only after `KC81`'s open has authenticated the carrier.
The carrier's framing, its overhead and the length check before its key is
used are `KC81`'s. The state written at the start holds `n` = 0, `link_0` and
`μ_0` zero, and `A_1`.

**The head**, the form an outside holder keeps and `extends` reads with no
key, 80 B exactly: `rid` at 0, `n` at 8 and `link_n` at 16, as in the sealed
state. The head carries `rid` so that a holder of several records' heads
checks each against its own record.

### 9.2 The parser

`log-scan` takes the identity the caller names, a bound and the store, and
returns `LogScan`. The bound is `(lb-exact n)`, from a sealed state, for the
writer's reopen and for the keyed verify, or `(lb-from n)`, from a held head,
for `extends`. The result is `(ls-frames spans)`, one `(offset, blen)` pair
per frame into the held store, or `(ls-refused at why)` with `why` an arm of
`LogRefusal`. ⚑ *DESIGN re-audit 2026-11-22: `ls-refused` also carries the spans judged whole before `at`, so a caller holds frames 1 to n of a store whose tail past n was refused without a second reader of the layout (§10, finding 1).* The scan copies no body. `log-fix-read` reads the sealed state
and the head and refuses by `FixRefusal`.

| refusal | at | when | verdict (§5 question 4) |
|---|---|---|---|
| `lr-header-cut` | 0 | the store is shorter than 8 B | `broken at 0` |
| `lr-record` | 0 | the header's `rid` differs from the caller's | `broken at 0` |
| `lr-length-cut` | k | one byte remains where frame k's length is due | `broken at k` |
| `lr-body-short` | k | `blen < seal-min + 1`, zero included | `broken at k` |
| `lr-body-over` | k | `blen > log-entry-limit` | `broken at k` |
| `lr-body-cut` | k | `blen` exceeds the bytes after the length field | `broken at k` |
| `lr-short` | k | the store ends at a frame boundary after k frames, k below the bound's n | `short of head` |
| `lr-extra` | n + 1 | an exact bound, and a whole frame n + 1 follows frame n | `fork at n+1` |
| `lr-link` | m | the recomputed `link_m` differs from the bound's, m its n | `broken at m` against a sealed state; `fork at m` against a head |
| `lr-seal` | k | the keyed pass: `body` k fails `E244`'s open under `K_k` | `broken at k` |
| `lr-agg` | n | the keyed pass: the refolded `μ_n` differs from the sealed `μ_n` | `broken at n` |
| `fx-length` | | a sealed state other than 128 B, or a head other than 80 B | the check runs nothing |
| `fx-record` | | its `rid` differs from the caller's | the check runs nothing |
| `fx-position` | | its `n` has the high word's top bit set | the check runs nothing |

Fourteen refusals: eleven in `LogRefusal`, three in `FixRefusal`. A
`broken at i` verdict carries its arm, so `KC82`'s step 2 reads why the
record broke; every arm names public structure.

**The order.** Each stage runs only when the one before it passed, except
where stage C says otherwise. ⚑ *DESIGN re-audit 2026-11-22: two more exceptions. Stage B runs whenever stage A judged frames 1 to the bound's n whole, whatever it refused past n; stage C, in a ceremony, runs over every frame stage A judged whole up to n, whatever A or B refused. The least position wins, and at one position a keyed refusal before a keyless one. A refusal past n then reads that the record through n passed every stage that ran (§10, finding 1).*

- **Stage A, structural, keyless.** It reads the 8 B header and one 2 B
  length per frame, and no body byte.
  1. The store is at least 8 B, or `lr-header-cut`.
  2. `rid` equals the caller's, or `lr-record`.
  3. With `o` = 8 and k = 1, per frame: at `o` = `len`, the walk ends, and
     fewer frames than the bound's n is `lr-short`. Otherwise:
     `len − o ≥ 2`, or `lr-length-cut`; read `blen`; `blen ≥ seal-min + 1`,
     or `lr-body-short`; `blen ≤ log-entry-limit`, or `lr-body-over`;
     `blen ≤ len − o − 2`, or `lr-body-cut`; record the span; `o := o + 2 + blen`.
  4. Under `lb-exact n`, with bytes left after frame n, frame n + 1 is judged
     by step 3's four tests and nothing past it is read: a whole frame is
     `lr-extra`, and any other is its own refusal at n + 1.
- **Stage B, the links, keyless.** From `link_0`, `link_k` for k = 1 to the
  bound's n, then `link_n` against the bound's link, or `lr-link`. Under
  `lb-from` it continues to the last frame and returns the record's own head.
- **Stage C, the keys, inside a ceremony only.** The derivations of §7 item 2,
  then for k = 1 to n: `E244`'s open of `body` k under `K_k` with the
  metadata above, the first failure `lr-seal`; then `t_k` and the fold; then
  `μ_n` against the sealed state, or `lr-agg`. Stage C also runs when stage B
  refused, since `KC82`'s step 2 needs the first failing position, which the
  keyless compare at m cannot give.

The writer's reopen runs stages A and B under `lb-exact` from its sealed
state. It holds no `K_k`, each erased at its step, so stage C is the
ceremony's verify alone.

**What the attacker's bytes reach before a key, and what that costs.** The
header compare, one length per frame and the digest over every frame. Stage A
spends one 2 B read and at most four compares per frame ⚑ *re-audit: six, step 3's end test and five tests, the count against n under `lb-exact` among them*. Stage B's digest
absorbs the 4 B label, `left-encode(k)` of at most 9 B, the 64 B link and
`blen` bytes at SHAKE256's rate of 136 B (the 200 B state less capacity 512,
`records/author-calls.md:670`). That is at most 31 permutation calls for a
frame at the ceiling, and one call for a body of at most 58 B, computed from
the widths and `unmeasured` in time. The smallest frame, 19 B at a
`seal-min` of 16 (35 B at 32), costs one call, so the worst rate is one call
per 19 B stored.

| bound | frames scanned | digests | store bytes read |
|---|---|---|---|
| `lb-exact n` | at most n + 1 | at most n | none past frame n + 1 |
| `lb-from n` | every frame | at most ⌈(`len` − 8) / 19⌉ permutation calls | all; the store's size is `KC74`'s (`docs/arcs/parts/crypto-primitives-K63.md:633`) |

Stage C's open reads the bodies under per-entry keys. The open is built to
take ciphertext an attacker chose, and its tag compare is `E244`'s in source,
with emitted code `K54`'s (`docs/arcs/parts/crypto-primitives-K63.md:632`).

**The arithmetic.** `0 ≤ o ≤ len` holds throughout. `len − o` is formed only
with `o ≤ len` known, `len − o − 2` only after `len − o ≥ 2`, and the one sum,
`o + 2 + blen`, only after `blen ≤ len − o − 2`, so the sum is at most `len`.
No product is formed: counts are compared with n as numbers. This holds at
any `len` below 2^63.

**One writer, one reader.** `crypto/record` holds `log-frame-put`, which
appends one frame through `E84`'s builder, whose sealed length is its cursor
(`docs/banks/attack-position.md:71`), and `log-scan`; `log-fix-put` and
`log-fix-read` for the 128 B and 80 B layouts. All four read every width, the
minimum and the ceiling from one table, `log-field-width`, as `ParcelField`
and `parcel-field-width` are the one statement of each width the parcel codec
reads (`docs/arcs/parts/shrednet-SN10.md:410`).

### 9.3 The Shard 4 sweep

Every class of the parcel decoder's table (`docs/banks/attack-position.md:326-354`),
its continuation (`:463-470`) and the length-prefixed record (`:560-569`),
the brief's named cases as rows of their own, and four classes a persisted
record adds (rows 33 to 36). H holds the store and no key; C is §7's captor.
`lib/crypto/record.chiral` does not exist, so today's state is absent for
every class. CWE lines are `CVCWECSV`'s.

| # | class | CWE | held by |
|---|---|---|---|
| 1 | input not validated before use | 20 (`:12`) | construction: `log-scan` is the one way from the store's bytes to spans, and every length is judged before the span exists; gate: the totality row (§9.4) |
| 2 | syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: the language is an 8 B header and frames of a 2 B length in range and that many bytes, ending at the store's end; every other string is a named arm of `LogRefusal` and no trap |
| 3 | fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: the header's `rid`, the sealed state's and the head's must each equal the caller's (`lr-record`, `fx-record`); each `blen` must fit the bytes after it (`lr-body-cut`) |
| 4 | two encodings of one entry; validated before canonicalized | 180 (`:156`) | construction: no canonicalization step. Every number has one 2 B or 8 B spelling, no field is optional, no padding exists, and the body is one deterministic seal per key, so one record state has one byte string; gate: the round trip both ways (§9.4) |
| 5 | untrusted data deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type or a constructor; the body is opened at the label the verifier names |
| 6 | a field that selects a code path before authentication | 807 (`:655`) | construction: the store holds two kinds of number, `rid`, compared for equality, and `blen`, which sizes one span. The profile, the step period, the label and the tag width are the verifier's, and no byte names them (§9.1) |
| 7 | uncontrolled recursion | 674 (`:575`) | construction: no nesting; the walk is one loop over frames |
| 8 | data amplification | 409 (`:354`) | construction: no compression or expansion; a span holds the store's own bytes |
| 9 | recursive entity expansion | 776 (`:628`) | construction: no references in the format |
| 10 | read past the input: a length larger than the remaining store | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction by order: `blen ≤ len − o − 2` is tested before any byte it covers is read, and stage A reads no body byte. `bget` answers past the end with no trap (`docs/definitions/bug-classes.md:54`, B2), so the order carries the class; gate: every `blen` from the remaining count to the remaining count plus one; a mutant dropping the test |
| 11 | a frame cut mid-field | 125 (`:108`), 1286 (`:874`) | construction: a store ending inside the header is `lr-header-cut`, inside a length field `lr-length-cut`, inside a body `lr-body-cut`, each at its frame; gate: the store cut at every byte offset of a three-frame store |
| 12 | length zero, and any length below the seal's minimum | 130 (`:113`), 1284 (`:872`) | construction: `lr-body-short` below `seal-min + 1`; the writer's predicate is the same; gate at 0, `seal-min` and `seal-min + 1` |
| 13 | a length at the ceiling and one over | 130 (`:113`), 1284 (`:872`) | construction: `lr-body-over` above 4096, tested before the remaining-bytes test, so an over-long length is refused as over whatever follows it; gate at 4096 admitted and 4097 refused, each with enough bytes behind it and without; a mutant swapping the two tests |
| 14 | a length field inconsistent with the data | 130 (`:113`) | construction: a length is the frame's only free number, and the next frame starts where it says; the store must end exactly at a frame boundary, so a wrong length shows as a later frame's refusal, `lr-extra` or `lr-short`, or, keyed, as `lr-seal` |
| 15 | a quantity read from the input: a frame count that disagrees with the sealed `n` | 1284 (`:872`) | construction: under `lb-exact` the count must equal n, fewer `lr-short` and more `lr-extra` (§8 fix 11), and the walk stops at n + 1; under `lb-from` fewer is `lr-short`. `n` itself is read only from an authenticated sealed state or a head, both `fx-position`-checked |
| 16 | an index or offset read from the input | 1285 (`:873`) | construction: no field indexes anything; the offset is the running sum of lengths already judged |
| 17 | integer overflow in offset arithmetic | 190 (`:165`) | construction: §9.2's arithmetic, subtractions on checked operands and the one sum formed after its bound, at any length below 2^63; no product of n and a width is formed |
| 18 | wrong byte order | 198 (`:173`) | gate: little-endian by §9.1, fixed by golden files with an asymmetric value in every multi-byte field (`blen` 258, `rid` and `n` with eight distinct bytes); a big-endian mutant |
| 19 | trailing bytes after the last frame | 349 (`:307`) | construction: the walk must end exactly at the store's end. Trailing bytes are read as frame n + 1 and refused by its own test, or as `lr-extra` when they form a whole frame; gate: one byte and one whole frame past frame n |
| 20 | two readers of one layout disagree: the writer and the verifier, or the verifier and a second reader | 436 (`:376`), 115 (`:98`) | construction: one module writes and reads every layout from one width table (§9.2), and nothing derived is stored, so no reader can trust a stored copy another recomputes. A second reader is `KC82`'s step 2 or a T1 copy compare, and each calls `log-scan`; a whole-copy byte compare needs no parse. Gate: a census over the resolved blob, `E244` row 19's form (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:780`), naming each def outside `crypto/record` that reads the store's bytes with `bget`, `unpack-u16` or `unpack-u32`, red on any. The census reads the blob because `PRB-236`'s split came from a grep and a parser reading one text differently (`records/lenses/problems.md:3128`). Construction once `enforcement/N54` keeps the store type's constructor ⚑ *re-audit: "each def that reads the store's bytes" names a data flow no census over a blob can follow while the store is plain `Bytes`. The decidable form: the store is `crypto/record`'s one-field type, entered from storage's bytes with no parse and left by one byte exit, and the census names every def outside `crypto/record` that cases its constructor or calls that exit, red on any caller off a list the SPEC fixes (the holder's write to storage)* |
| 21 | authenticity not verified | 345 (`:303`), 347 (`:305`) | construction for C's past and H's edits under the keyed verify: stage C's seals and `μ_n`. Stages A and B authenticate nothing alone; stage B's compare holds against H only through the custody-sealed `link_n` or a held head. Limits as §7's table states them (`docs/arcs/parts/crypto-primitives-K63.md:619-633`) |
| 22 | a frame read at a weaker form than written | 757 (`:610`) | construction: no form byte exists, and the step period is the verifier's profile; a verifier at Shape A's setting against a stepped record fails its seals, and no byte moves a verifier to a weaker setting |
| 23 | frames replayed from an older copy of the store | 294 (`:254`) | limit: the rollback rows of §7 and §8 (`docs/arcs/parts/crypto-primitives-K63.md:623-624`, `:772-773`); the frame adds no position of its own, so an older copy is a valid prefix |
| 24 | decode cost driven by the writer: many small frames | 400 (`:345`), 1050 (`:724`) | construction: per frame one 2 B read, four compares ⚑ *re-audit: six, as §9.2's mark* and one permutation call per 19 B stored at worst (§9.2), with no allocation chosen by content in stage A; under `lb-exact` at most n + 1 frames. Limit under `lb-from`: linear in the store, whose size is `KC74`'s (`:633`) |
| 25 | memory allocated from a length the input names | 789 (`:641`), 770 (`:622`) | construction: stage A allocates nothing sized by `blen`; stage B's digest input, at most 4169 B, is copied only after both length tests |
| 26 | memory kept per frame by the passes | 400 (`:345`), 770 (`:622`) | limit: the bump arena never frees (`docs/banks/attack-position.md:319`), so stage B keeps each frame's digest input and output, at most 4233 B per frame by the widths, intermediate copies `unmeasured`; a region per frame, reset by `E82` once it builds (`docs/banks/attack-position.md:78`), bounds it to one frame's |
| 27 | a size claimed by one party drawing a fetch from another | 406 (`:351`), 405 (`:350`) | construction under `lb-exact`: no byte past frame n + 1 is read, so a copy's surplus is never fetched by the scan. Limit: a T1 copy's transport and its cap are `KC74`'s |
| 28 | a value read as another kind | 843 (`:678`) | construction: the body is received at the `x-seal t128` the verifier names, by `wire-duplex-out`'s length rule (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:728-732`); no byte names the label |
| 29 | a decode branch timed to reveal content | 208 (`:182`) | construction in source: stages A and B branch on lengths, `rid` and public digests only, and every stored byte is public to H; stage C's tag compare is `E244`'s (`docs/arcs/parts/crypto-primitives-K63.md:632`). Limit below source, `K54` |
| 30 | a malformed frame crashing the reader | 617 (`:529`), 248 (`:216`) | construction: `log-scan` and `log-fix-read` are total, an arm per refusal; gate: the totality row |
| 31 | padding filled from memory not cleared | 212 (`:186`), 226 (`:196`) | construction: no padding exists; the writer emits exactly `2 + blen` bytes from the length and the seal's output through a builder whose sealed length is its cursor (`docs/banks/attack-position.md:71-72`) |
| 32 | a field or padding used as a storage channel | 515 (`:441`) | construction against H: every byte is `rid`, a judged length or seal output H cannot forge. Limit: entries written after a capture, §7's shared limit |
| 33 | another record's store presented whole | 345 (`:303`) | construction: the header compare, `lr-record`, before any length is read; the sealed state and the head carry `rid` and are compared the same way |
| 34 | a crash-torn append read as data | 754 (`:607`) | construction for detection: a torn frame n + 1 is its cut refusal, a whole one written before the state is `lr-extra`. Limit: nothing in the bytes tells a crash from H's cut, until one write per step lands whole or absent (`docs/arcs/parts/crypto-primitives-K63.md:578-581`, `records/author-calls.md:682`) ⚑ *re-audit: the bytes do tell a crash from H's cut once the frame lands before the state (`:581`'s mark): a crash leaves a tail past the sealed n, a cut leaves fewer than n frames, `lr-short`. What they cannot tell apart is a crash's torn tail and a tail H appended, and neither enters the record: the reader reports it at n + 1 with frames 1 to n checked and their spans, and whether the writer cuts the tail and goes on or stops for full handling is the profile's response (§5 question 4, `records/author-calls.md:612`). The limit is a power loss persisting the state before the frame, until a sync crossing lowers; no roster row owns that crossing* |
| 35 | the sealed state's bytes | 20 (`:12`), 1286 (`:874`) | construction: read only after `KC81`'s open authenticates the carrier, then exactly 128 B, `rid` and `n` checked (`fx-*`). The carrier's own parse is `KC81`'s |
| 36 | a head from an outside holder | 20 (`:12`), 345 (`:303`) | construction: exactly 80 B, `rid` and `n` checked; a head whose n exceeds the store reads `lr-short` within the store's cost, and one whose link differs reads `fork at m`. Limit: a forged head is its holder's, `KC74` through T1 |

36 classes. Nine carry a named limit (rows 21, 23, 24, 26, 27, 29, 32, 34,
36), two of them wholly (rows 23 and 26). Two classes are absent from
[[bug-classes]] (grep of `docs/definitions/bug-classes.md` for `807`, `torn`
and `partial write`, 2026-11-22: no hit), named here for the register: a field
that selects a code path before authentication (row 6), and a crash-torn
append read as data (row 34). The two-readers class is at
`docs/definitions/bug-classes.md:660`. ⚑ *re-audit: row 34's class is the persisted-write case of the register's "malformed structure, or a physical condition, mishandled" (`docs/definitions/bug-classes.md:515`, CWE-228 and CWE-1384), which the grep missed by its words; what row 34 adds is the commit point that tells a crash's tail from a cut. Row 6's class is absent as itself; the register's downgrade row (`docs/definitions/bug-classes.md:661`, CWE-757) is its case where the path selected is a weaker form. Each goes to the register as a sharpening of the row it extends.*

### 9.4 What the SPEC gates, and what other files owe

The mechanisms above name these gate rows; their numbers are the SPEC's.

- **Totality.** Every `blen` from 0 to 4097, at `seal-min` 16 and 32; a
  three-frame store cut at every byte offset; each returns its named arm. ⚑ *re-audit: and `blen` 32768 and 65535, each `lr-body-over`, so a reader that sign-extends the u16 and refuses as short is red; and under `lb-exact` a torn and a whole frame n + 1 after an intact and after an edited frame k ≤ n, the edit's refusal winning (`:945`'s mark)*
- **Round trip both ways.** Every store `log-frame-put` writes scans to its
  spans, and every store `log-scan` accepts is rewritten byte-equal from them. ⚑ *re-audit: the same both ways for `log-fix-put` and `log-fix-read` over the sealed state and the head, so a split of the writer from the reader of either fixed layout is red*
- **Golden files** for the store, the sealed state and the head, with the
  asymmetric values of row 18.
- **The census** of row 20.
- **Mutants:** the over test after the cut test (row 13); `≥` for the end
  test (row 19) ⚑ *re-audit: equivalent, since `o ≤ len` holds throughout and `o ≥ len` is `o = len`, so it cannot redden; the row-19 mutant is the walk ending once fewer than 2 bytes remain, which accepts one trailing byte under `lb-from`*; big-endian (row 18); a reader trusting a stored link (row
  20); frame n + 1 left unjudged under `lb-exact` (row 15); the remaining-bytes
  test dropped (row 10).

**Owed by other files:**
- `docs/arcs/key-custody-arc.md:498` (`KC74`): `log-entry-limit` at 4096 B,
  to confirm or lower against its events; `rid` as an 8 B number distinct
  among the records under one ceremony root, its assignment `KC74`'s;
- `docs/arcs/key-custody-arc.md:528` (`KC81`): the carrier's plaintext is
  128 B exactly, and the carrier's length is checked before its key is used;
- `docs/banks/wire.md:871-899`: output-map rows for `g-log-link`, `g-log-agg`
  and the three `d-log` arms, in the change where `E207` takes them
  (`docs/banks/wire.md:903`); `g-log-link`'s line is the head's, and whether
  the head travels on a wire is `KC74`'s;
- `docs/definitions/bug-classes.md:660`: rows 6 and 34's classes, for the
  register;
- `docs/banks/attack-position.md:643`: the shard drafted beside this run,
  appended by the orchestrator.

## 10. DESIGN re-audit, 2026-11-22: §9 and §8's block

Bounded to §9 (`docs/arcs/parts/crypto-primitives-K63.md:809-1091`), the ⚑
marks at `:48`, `:208`, `:536`, `:598`, `:600`, `:608` and `:631`, and §8's
block (`:702-712`). Nothing §8 passed was reopened. No probe ran: every case
below is decided by the layout and the parser's stated order.

**Verdict: PASS, 15 fixes. Status `audited`.** §8's block is closed: §9.1
states every field, width, byte order, delimiter, minimum and ceiling, and
§9.3 answers every Shard 4 class. No author FLAG. The mint flip,
`python3 tools/pack/pack.py crypto-primitives/K63 --mint`, writes the catalog,
the ledger and the arc's roster row, which lie outside this run's surface, and
is the session's next step.

### Findings

1. **A crash-torn append, and the order that decides it.** §9 named no write
   order, and §7 item 5 read *"a crash leaves the state ahead of the record"*
   (`:579`), the order under which a crash and H's cut both leave fewer frames
   than the sealed `n` and nothing tells them apart. With the frame written
   first and the sealed state replaced after it, a crash leaves the store
   ahead of the state and a cut leaves it behind, so the sealed `n` decides:
   below `n` is `lr-short`, a cut; past `n` is a tail that is no entry,
   whether a crash tore it or H appended it. §9.2's order then hid the answer:
   stage A's refusal at n + 1 stopped stage B and stage C, so a torn tail
   returned `broken at n+1` with frames 1 to n unchecked, and an edit at k ≤ n
   behind a torn tail read as the tail. Fixed at `:581` (the order), `:920`
   (`ls-refused` carries the spans judged whole), `:945` (stages B and C run
   over frames 1 to n whatever stage A refused past n; the least position
   wins, keyed before keyless at one position), `:1051` (row 34) and `:1067`
   (gate rows). The reader neither drops the record nor admits the tail; the
   writer's response to a tail is the profile's (§5 question 4,
   `records/author-calls.md:612`). A power loss can persist the state before
   the frame until a sync crossing orders them, and no roster row owns that
   crossing (grep of `docs/arcs/` for `fsync`: `K30` and this design only).
2. **The executable packet was the stale one.** `pack.py --mint` takes the
   first two `E<NN>` rows of the section headed "mint packet"
   (`tools/pack/pack.py:1382-1392`, `:1030-1037`), which were §6's rows of
   before N1 ruled, naming `K19` and three `d-log` keys. §7 item 6 and the
   marks at `:598` and `:600` restated them where the flip does not read.
   Fixed at `:347-350`: both rows restated in place with every mark applied.

### The brief, point by point

1. **The layout on paper.** No hole.

   | case | refusal |
   |---|---|
   | `blen` from 0 to `seal-min` | `lr-body-short` at k |
   | `blen` 4096 | admitted with 4096 bytes behind it, else `lr-body-cut` |
   | `blen` 4097, and 0xFFFF | `lr-body-over`, tested before the cut test |
   | the store ends inside `blen` | `lr-length-cut` |
   | inside a body | `lr-body-cut` |
   | the header alone | intact under n = 0; `lr-short` under n > 0 |
   | an empty store | `lr-header-cut` |
   | trailing bytes after frame n | under `lb-exact`, frame n + 1's own refusal or `lr-extra`, with frames 1 to n checked (finding 1); under `lb-from`, the refusal of the frame they start |
   | frames above and below the sealed `n` | `lr-extra`; `lr-short` |
   | a header `rid` other than the sealed state's | `lr-record` or `fx-record`: both compare with the caller's `rid` |
   | another record's store under one sealed state | `lr-record`; with its header rewritten, `lr-link` at n and, keyed, `lr-seal` at 1 |
   | a sealed state of 127 or 129 B | `fx-length`, after `KC81`'s open |
   | a head from another record | `fx-record`; with its `rid` rewritten, `lr-link`, `fork at m` |

2. **An entry moved.** The position enters the link input as
   `left-encode(k)` (`:862`) and the seal's metadata (`:889`). The `rid`
   enters the seal's metadata (`:889`) and the start's context (`:425`).
   The link covers no `rid`, so keyless a move across records shows only
   against a `rid`-checked sealed `link_n` or head, which is §7's mark at
   `:621`. Each move fails for a stated reason.
3. **The widths.** `link_n` at 64 B rests on §5 question 7
   (`records/author-calls.md:638`) and `μ_n` at 16 B on question 6 (`:637`).
   Neither has a line in
   `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:124-130`,
   and `d-log`, `g-log-link` and `g-log-agg` have no arm at
   `docs/elements/specs/E207-domain-separator-SPEC.md:96-98`; both are owed,
   as `:648-650` lists. `g-log-agg` would be the first 128-bit `DigestUse`
   arm. Its basis is `:637`'s tag rule: the fold's inputs `t_j` are secret
   to every party below t, so forging `μ_j` is a guess at 2^-128, and a
   128-bit digest's 64-bit collision bound reaches no attacker (C reseals the
   state with any `μ` and still cannot seal a frame below t). `A_{n+1}` at
   32 B holds by `d-ratchet rs-next` at 256
   (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:128`).
4. **The keyless work bound.** The digest absorbs M = 4 + |`left-encode(k)`|
   + 64 + `blen` bytes, |`left-encode(k)`| at most 9, and costs ⌊M / 136⌋ + 1
   calls; the 64 B read fits the last block's rate. The smallest frame, 19 B,
   gives M ≤ 94, one call. A body of 58 B gives M = 135, one call, and 59
   gives two. The ceiling gives M = 4173, 31 calls. Per frame of F bytes the
   calls are at most F / 19: one call below F = 35, and (F + 211) / 136 ≤ F / 19
   from there. So the stated bound holds at every legal frame, and the
   `lb-from` total of ⌈(`len` − 8) / 19⌉ holds. Stage A's compares per frame
   are six (fixes at `:975`, `:1041`).
5. **The sweep.** The parcel table's 23 classes
   (`docs/banks/attack-position.md:332-354`) are rows 1 to 5, 7 to 10, 14 to
   24 and 28 to 30; its continuation's two (`:469-470`) are rows 31 and 32;
   the length-prefixed record's four (`:566-569`) are rows 14, 17, 25 and 27.
   None dropped. Every refusal a row names is among the fourteen. Each limit
   names its owner, except row 32's, which every construction in FD-108
   shares, and row 34's sync crossing, which no row holds. Of the two classes
   said to be new, row 34's sits under
   `docs/definitions/bug-classes.md:515` and row 6's is absent with its
   downgrade case at `:661` (fix at `:1061`). Row 20's census named a data
   flow no census over a blob follows while the store is plain `Bytes`
   (fix at `:1037`).
6. **The crash-torn append.** Finding 1.
7. **One writer, one reader.** `crypto/record` holds both, over one width
   table (`:999-1005`). The round trip covered frames alone; it now covers
   the two fixed layouts (`:1070`). The row-19 mutant `≥` was equivalent
   under `o ≤ len` and could not redden (fix at `:1075`).
8. **The mint packet.** One element. Its build waits on `key-custody/KC17`
   (the opener), `key-custody/KC81` (the sealing call, the carrier, the
   state written after its frame), `E216` step 4, `E244` steps 3 and 4,
   `E207`'s three arms, `crypto-primitives/K30`'s site for a key that seals
   once, and `E84`'s builder (`docs/elements/ledger.md:175`, `design`); the
   memory rung on `KC18`, `CU4` and `K68`, row 26's region on `E82`, and row
   20's construction on `enforcement/N54`, each a named surface the element
   calls.

**Prior art.** No new query ran. The frame-then-state order rests on the
inequality it makes between a crash and a cut, and leans on no source; the
tree's pinned precedent for a state that tells a crash from a cut is
SCHNEIERKELSEY99:605-621, which §7 item 5 cites. The commit record of
write-ahead logging is the familiar form of the same order, unpinned and not
relied on.

**Owed by other files:**
- `docs/arcs/key-custody-arc.md:528` (`KC81`): the sealed state replaced only
  after its frame lands, and replaced whole, written beside and renamed, so a
  torn state never opens;
- `docs/arcs/key-custody-arc.md:498` (`KC74`): the writer's response to a
  tail past the sealed n, profile-set with full handling canonical, and an
  entry that records a tail cut back;
- `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:124-130`:
  `g-log-link` at 512 on `:638`, `g-log-agg` at 128 on `:637`'s tag rule,
  `d-log` at 256 as a derived key;
- `docs/banks/wire.md:871-899`: a `crypto/record` module row, which
  `docs/banks/wire.md:903` asks of a new `crypto/` module in the same change;
- `docs/banks/attack-position.md:645-697`: rows 20, 24 and 34 and the closing
  paragraph as corrected at `:1037`, `:1041`, `:1051` and `:1061`;
- `docs/definitions/bug-classes.md:515` and `:661`: row 34's and row 6's
  classes, each as a sharpening of the row it extends;
- a roster row for the sync crossing, homed by the session.
