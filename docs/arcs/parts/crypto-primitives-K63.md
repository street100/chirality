---
row: crypto-primitives/K63
arc: crypto-primitives
title: the audit record's chain. **The problem**: `key-custody/KC74` holds an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed under a working key with a 16-byte tag (`docs/arcs/key-custody-arc.md:498`), so a removed or altered entry shows. A chain detects a change inside it and not a truncation at its end or a whole record replaced, and an attacker who takes the working key can rewrite every entry after it. Candidates: a hash chain under `K4` anchored outside the record, which `KC74` already names (`KC82`'s RQ2), and assumes the anchor out of the attacker's reach; forward-secure sealing, each entry's key derived one-way from the last and the last erased, so a key taken today forges no earlier entry, Schneier and Kelsey's and Ma and Tsudik's, named and left unfetched at `records/findings.md:2808`, which assumes erasure is real; and a tree over the record (`K6`), whose root a witness holds and whose inclusion and consistency proofs `K42`'s transparency log shares, which assumes an honest witness or copies held by independent writers (T1). Requirement 6: an entry names a key, a capability or a ceremony and no user, and whether an entry names a person is `KC74`'s and the user model's. Requirement 8 indexes each entry's seal by the record and its position. Research owed: `KG6`
kind: primitive
origin: new
req: 2, 8; reads 6
status: blocked
blocked-on: NEEDS-AUTHOR N1, the record's serial key edge, which is `records/author-calls.md:684` read for this consumer
updated: 2026-10-04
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
| one keyed mode: the 12-round duplex carries sealing, tags, keystream, key wraps; derivation at 24 rounds | `records/author-calls.md:639` | ruled | `K19` (`docs/arcs/crypto-primitives-arc.md:220`, `open`, `unminted`) |
| the record's tag at 16 B (the session's application, open to veto) | `records/author-calls.md:637` | ruled | E212 |
| collision is the 64 B commitment's concern, and a name's length does not carry it | `records/author-calls.md:638` | ruled | `K50`, E217 |
| Keccak-p[1600, 12 or 24] | `lib/crypto/keccak-p.chiral` (61 lines, step 1 of 5) | building | E205 |
| SHAKE256, the unkeyed instance | `docs/elements/ledger.md:477` (E206); SPEC `status: blocked` on `records/author-calls.md:675` | design | — |
| the use label: `DigestUse`, `DeriveUse`, `DuplexUse` over one tag byte; a new arm is caught by the compiler only once N2 lands | `docs/elements/specs/E207-domain-separator-SPEC.md:96-98`, `:61` | SPEC audited | — |
| the key-and-context index | `docs/elements/ledger.md:485` (E214) | design | — |
| the derivation tree: parallel edges; a node derives, and a leaf never derives | `docs/elements/catalog.md:665` (E216) | design | — |
| whether any edge of that tree is serial, each step erasing its parent (FARFREKEY:78, :174) | `records/author-calls.md:684`; `docs/arcs/parts/crypto-primitives-K35.md:170-194` (Shape C) | `unreviewed`, recommendation none | — |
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
   Whether any edge is serial is `records/author-calls.md:684`, unreviewed.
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

  `A_1` is a leaf the ceremony derives from the root (`KC82`, E216). A
  verifier holding `A_1` rederives every key, checks every seal, refolds
  `μ`, and compares the result with `μ_n` and with any outside head. Schneier
  and Kelsey give the per-entry derived encryption key (SCHNEIERKELSEY99,
  steps 1 to 8, with :366 the key step), and Ma and Tsudik give the
  aggregate with its macs erased. The two run under separate keys, as FssAgg
  runs A and B (MATSUDIK08:513-560). How often the key steps is a parameter,
  as UPD is (MATSUDIK08:496-500). The canonical value is one step per entry.
- **Costs:** per entry, three SHAKE256 calls, one duplex seal and one duplex
  tag, against A's one and one, all `unmeasured`. Stored: 64 B of link and
  16 B of seal tag per entry, 16 B of `μ`, and one 32 B secret, against
  requirement 5's floor. Verifying from `A_1` replays every step. Erasure must
  be real: the secret lives in registers (`KC62`) and is persisted only sealed
  under a custody key (`KC81`). Flash erasure and the missing sync crossing
  (`:682`) are a stated limit.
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

- **Chosen, conditional on N1: Shape B, with the head form shared by A and D.**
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
  design then records the captor's full rewrite as a named limit, not a gap.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| N1 | Does the record's key step serially, each entry's key derived one-way from the last and the last erased? | **NEEDS-AUTHOR** | Carried by `records/author-calls.md:684`. See below |
| 2 | What enters an entry, who appends, and how append-only is typed | DEFERRED (`key-custody/KC74`) | `:612`. The primitive takes an opaque entry body |
| 3 | Where heads are held, and by how many independent writers | DEFERRED (`key-custody/KC74`) | `:612`, T1; KS-60 finds one device has none |
| 4 | What a break triggers | RESOLVED: not this row's | `:612`, profile-set, with full handling canonical, run by `KC82`'s step 2. The primitive returns `intact`, `broken at i`, `short of head` or `fork at i` and decides nothing |
| 5 | Which hash, which keyed mode, which round counts | RESOLVED | `:639`, `:670`, `:673`. Links, the aggregate fold and key steps use SHAKE256 at 24 rounds; the seal and `t_i` use the 12-round duplex |
| 6 | Tag length | RESOLVED, 16 B | `:637`'s application names *"the record"* at 16, the session's reading, open to veto; E212 carries it in the type |
| 7 | Link length | RESOLVED, 64 B | A head is a commitment its writer could otherwise collide before anchoring, and `:638` puts collision on the 64 B length (SHAKE256 at capacity 512, `:670`) |
| 8 | No user in an entry or the module | RESOLVED | requirement 6, E219's check |
| 9 | Each output indexed by key binding and use | RESOLVED | requirement 8, E214. The position enters the context. The accepted case's gate row waits on GAP-29's lowering |
| 10 | Separate keys for the stored seal tag and the folded mac | RESOLVED as the shape, with evidence owed | MATSUDIK08:720-723 shows the folded tags must never be exposed; FssAgg's A and B, and Schneier-Kelsey's per-entry key, are the precedent. The arrangement owes its evidence under `:621`, which the research below supplies |
| 11 | The duplex construction itself | DEFERRED (`crypto-primitives/K19`) | `open`, `unminted`. Shape B's seal and tag wait on it |
| 12 | The nonce under a key used once | DEFERRED (`crypto-primitives/K30`) | each `K_i` and `M_i` keys one call, so the nonce is fixed per key; `K30`'s design holds the site |
| 13 | The head and the step secret as linear values with a kept constructor | DEFERRED (E206) | the same carriers E206's SPEC waits on through `:675`: PRB-113, GAP-28, PRB-112 |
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
  rederive an old key once it has stepped past it.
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
  as a second consumer. That cell is outside this run's write surface.

## 6. The mint packet

Not executable until N1 rules. If it rules (a), the element below drops the
step and the aggregate, which shrinks the size estimate.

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
    about 15 lines on E207's own encoding table.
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
  - `:684`'s cell naming this row;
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
