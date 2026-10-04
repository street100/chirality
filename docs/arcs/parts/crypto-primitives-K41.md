---
row: crypto-primitives/K41
arc: crypto-primitives
title: key distribution through a relationship: two parties with no shared key, and an intermediary each already shares a key with, get a fresh key from it, and the row states what the intermediary learns. The published solve is Needham and Schroeder's symmetric protocol, 1978, with the replay Denning and Sacco found in it, 1981, both from memory and unpinned. It assumes the intermediary is trusted with the key it chose, and the intermediary learns that two of its relationships met, which requirement 6 bounds. Shares sent through several intermediaries on disjoint paths remove the one trusted party, and that case is `K40`. Research owed: `KS3`
kind: decision
origin: new
req: 1, 6; reads 4, 7, 8, 9
status: blocked
blocked-on: NEEDS-AUTHOR Q1, what a key from one intermediary is worth in the canonical profile
needs-author: [Q1]
updated: 2026-10-04
---

# crypto-primitives/K41: key distribution through a relationship

The full row is `docs/arcs/crypto-primitives-arc.md:564`. Its research row is
`KS3` at `:580`, answered by `records/findings.md` FD-115 (`:4044-4057`).

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** A and B share no key. Each shares a link key with an
  intermediary I. After one exchange, A and B hold one fresh key, or hold
  nothing. A replayed exchange gives nobody a key, including an exchange
  replayed after an old distributed key has leaked. What I learns and what I
  holds is stated in the type of the key it produced, so a caller that needs a
  key I never held cannot be handed this one. I is told link handles and never
  a user.
- **Serves:** requirement 1 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:98`), "Every primitive here is a
  translation before it is a module", and requirement 6 (`:142-144`), "Nothing
  in this arc names a user. Observable: the crypto modules carry no identity,
  principal or permission type." It reads requirement 4 (`:135`, the draw),
  requirement 7 (`:145`, the position), requirement 8 (`:162`, the index) and
  requirement 9 (`:1159`, the four placements and the profile minimum).
- **Goal:** [[goals/own-web]], condition 4. It also reads condition 3,
  `docs/goals/own-web.md:43-44`, *"no global namespace and no authority"*. I is
  a relationship both parties chose and has no authority over anyone else.

## 2. What the tree holds

Measured 2026-10-04 at `6c3222c`.

- **Bank:** none. No bank names key distribution, an intermediary or a
  relationship key. `grep -il "key distribution\|intermediar\|relationship"
  docs/banks/*.md` matches only `docs/banks/verification.md:60`, and that line
  is about testing floors. The thirteen banks at `docs/banks/INDEX.md:25-37`
  hold no crypto concept. This is the same gap `K42` reported
  (`docs/arcs/parts/crypto-primitives-K42.md:47-56`). The concept splits into
  these shards: the link keys (`K12`, and pairing in person), the wrap
  (`E207`'s `x-wrap`), the draw (`E215`), the index (`E214`), freshness (`K30`,
  `K47`), the channel's rung (`K42`'s `via`), and the second input that removes
  I's knowledge of the key (`K40`, `K11`). This run writes one file and does
  not build the bank. The bank is owed in §6.

### The rulings this row reads

| ruling | what it fixes here | where |
|---|---|---|
| the seam is problems first; the refinement centres in-person seeds and secured routes through relationships; the KEM stays only for cold contact and is no focus | the row exists as a symmetric solve, and a public-key step inside it would be a second KEM consumer | `records/author-calls.md:627` |
| one permutation, one keyed mode | wraps run on the 12-round duplex | `:639` |
| the rung is a grade, and composition takes the weaker | a key I brokered composes at I's rung | `:616` |
| canonical goes most hardened, configurable | the profile sets the minimum rung a meeting key must reach | `:605` |
| open, unanswered here | the counter across a restart, `:682`; the forgery budget, `:683`; the counter on air, `:676` | `records/author-calls.md:682`, `:683`, `:676` |

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the published record: in NS78, DS81 and Kerberos V5 the server is told both identities in the clear and generates the session key; no published fix hides either | `records/findings.md:4047-4052` (FD-115 §1 to §3) | pinned research, OPEN | this row |
| NS78's freshness: five messages, a nonce handshake, three with a cached ticket | `records/findings.md:4048` (NS78:366-367) | pinned | Shape A |
| DS81's replay: an old leaked session key lets an attacker replay the ticket and pass the handshake; the fix is a timestamp, three messages, clocks within a minute or two, no caching | `records/findings.md:4050` (DS81:53, :128, :156, :171, :179) | pinned | Shape A |
| DS81's public-key variant, where A chooses the key and the server never sees it | `records/findings.md:4050` (DS81:233) | pinned | Shape C |
| Kerberos: clocks within about five minutes plus a replay cache at every server; a compromised KDC compromises every server relying on it; a subkey proposed under the KDC's session key is readable by a KDC that records | `records/findings.md:4052` (RFC4120:701, :1708, :6580, :1869) | pinned, the subkey reading inferred | Shapes A, B |
| no pinned symmetric-only variant hides the meeting or the key from the server | `records/findings.md:4054` (FD-115 §4) | pinned negative | Shape B |
| the disjoint-path bounds: secrecy against readers alone at `t + 1` paths, `3t + 1` one-way and `2t + 1` two-way against corrupters; no source says how a sender learns paths are disjoint | `records/findings.md:4104`, `:4114` (FD-119) | pinned | Shape B |
| no pinned route model delivers hop keys through relationships | `records/findings.md:4082`, `:4085` (FD-117) | pinned negative | Shape B |
| the link key: pairing's output is a link key, each end's role, and the counter at zero | `docs/arcs/parts/crypto-primitives-K47.md:249-252`; the PAKE's output typed as a link secret, `docs/arcs/parts/crypto-primitives-K12.md:20-27` | DESIGNED, both blocked | the link keys I holds |
| the wrap use label `x-wrap`, tag `0x83`, 128-bit tag | `docs/arcs/parts/crypto-primitives-K23.md:189`; `E207` | SPEC audited | every wrap here |
| the 12-round duplex AEAD that seals a wrap | `docs/arcs/crypto-primitives-arc.md:220` (`K19`) | open row | every wrap here |
| the draw: once per identity through one linear cap, reachable from a per-pairing, per-ceremony, per-open or off-path position; a secret draw returns only into custody | `docs/elements/catalog.md:664`, `docs/elements/ledger.md:486` (`E215`) | DESIGNED, minted | I's draw |
| the index: a brand per opened root and a use label, two named exits, the refusal over provenance | `docs/elements/catalog.md:663`, `docs/elements/ledger.md:485` (`E214`) | DESIGNED, minted | the distributed key |
| the derivation tree: one SHAKE256 edge per child under a label and framed context | `docs/elements/catalog.md:665`, `docs/elements/ledger.md:487` (`E216`) | DESIGNED, minted | the combined key under Shape B |
| the nonce discipline: a counter per key and a receive window; under R2, an epoch key drawn at each open with the counter in RAM only | `docs/arcs/parts/crypto-primitives-K30.md:197-201`, `:270-275`; `status: blocked` (`:8-9`) | DESIGNED, blocked on `:682-683` | Shape A's freshness |
| the delivering channel as a closed sum `via`: `in-person`, `routes`, `intermediary`, `logged`, composing at the weaker | `docs/arcs/parts/crypto-primitives-K42.md:276` | DESIGNED, blocked | the rung on the key |
| the combiner, one key that holds while any input holds | `docs/arcs/crypto-primitives-arc.md:212` (`K11`) | open row, `KS7` unrun | Shape B |
| shares over disjoint routes | `docs/arcs/crypto-primitives-arc.md:563` (`K40`) | being designed by another session | Shape B |
| this row named as a requirement-6 consumer | `docs/arcs/parts/crypto-primitives-K17.md:53` | DESIGNED | the census |
| positions: per pairing "once per relationship, ever", per ceremony "once per route" | `.planning/REACH-MODEL.md:509-510` (ST) | DESIGNED | requirement 7 |
| no wrap, AEAD, distribution or link module in `lib/` | `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral` | none | nothing |

### Prior art

Pinned through FD-115: NS78 (transcribed), DS81 (transcribed), RFC4120 (raw).
Not pinned and from memory, listed as unpinned at
`records/findings.md:4054`: Otway-Rees, Yahalom and Neuman-Stubblebine, which
are the nonce-only alternatives to DS81's clocks; Kerberos PKINIT; and Lowe's
attack on the public-key NS protocol. The session also recalls, unpinned, that
hybrid key exchange derives one key from two independent inputs by a KDF.
That recollection is owed to `KS7`.

## 3. The delta

The published record answers the row's question (FD-115). Nothing in the tree
does the following:

1. **No distribution exchange.** No message is defined in which I draws a key,
   wraps it under two link keys, and binds both wraps to the request that asked
   for them.
2. **No freshness choice.** FD-115 prices three published options: a two-message
   handshake that still falls to DS81's replay, clocks with no caching, and
   clocks plus a replay cache. The tree has a fourth option the sources lack.
   Every link already carries a counter from pairing (`K47.md:249-252`) and a
   receive window (`K30`). Nothing yet reads that counter as the freshness of a
   brokered key.
3. **No statement of what I learns, in the type.** A key I brokered and a key
   carried in person are the same value. `K42`'s `via` names the channel for a
   public name and not for a secret key, and nothing sets the rung of a
   brokered key.
4. **No form for blinding I to the key.** FD-115 §4 found no symmetric
   variant. The only pinned variant that keeps the key from the server is
   public-key (DS81:233). The tree's own candidate combines I's key with a
   second input that I never sees. That input must travel by a channel I is not
   on, which is `K40`'s or an in-person exchange. Neither form is designed.
5. **No reduction of what I learns about the meeting, by any shape.** I
   forwards between two of its own links, so it learns that link `a` and link
   `b` met, and when. FD-115 §4 found no published variant that hides this,
   and none of the shapes below hides it. Requirement 6 bounds I only by what
   it is told: two link handles and a request. It is never told a user.
6. **No translation.** Requirement 1 puts NS78 and DS81 in
   `docs/translations/` before any module, and none exists there. Pins are now
   available (FD-115 evidence, `records/findings.md:4055`).

**Verdict:** a delta. Items 1 to 3 form one small element over `E207`, `E214`,
`E215` and `K30`. Item 4 is a composition that `K40` and `K11` own. Item 5 is
a limit, stated and not built. Item 6 is a translation run owed under
requirement 1. What the canonical profile accepts from item 1 alone is the
author's (§5 Q1).

## 4. The shapes

### Shape A: the published trusted-intermediary exchange, freshness from the link counters

- **Form:** three messages and no clock.
  1. A to I, under the A–I link at that link's counter: a request naming B's
     link handle, plus an opaque peer handle that A chooses and that B will see
     in place of A's identity.
  2. I draws `k` once through `E215` (per-ceremony position). I seals two
     wraps under `x-wrap`. The wrap for A is under the A–I link at I's next
     counter on it. The wrap for B is under the I–B link at I's next counter on
     that link. Each wrap's context frames both link handles, the peer handle
     and the direction, so a wrap issued for the pair `(a, b)` does not open
     as one for `(a, c)`. I sends both wraps to A.
  3. A to B: B's wrap, which is NS78's ticket.

  B opens the wrap at its own I–B receive window. The window accepts each
  counter value once. A ticket replayed after an old `k` has leaked carries a
  counter the window has already consumed, so B refuses it. Under `K30`'s R2 a
  ticket from an earlier open is sealed under an earlier epoch key and does not
  open at all. That is DS81's attack (DS81:128) refused with no clock and no
  cache beyond the window the link already keeps. `k` enters at A and B
  through `E214`'s receive exit as a new root, branded per opening, and
  carries `via intermediary` as its rung. I erases `k` after sending.
- **Costs:** three messages, DS81's count, with no clock (DS81:171) and no
  per-server replay cache (RFC4120:1708). A ticket waits only as long as B's
  window admits it. I learns the meeting and holds `k`, and an active I can
  impersonate either party to the other. A compromised I exposes every key it
  brokers from then on (RFC4120:6580). A compromised link key exposes every
  `k` ever wrapped under it from recorded traffic, unless the link rekeys per
  epoch, which is `K30`'s R2. Freshness rests on `K30`, which is blocked on
  `records/author-calls.md:682-683`. Reading the link counter as freshness is
  the tree's own idea. Its nearest published relatives, Otway-Rees and Yahalom,
  are unpinned.
- **Forbids:** replay, a ticket opening for another pair, and a user name
  reaching I. It forbids nothing I can do with what it holds.

### Shape B: I's key blinded by a second input I never sees

- **Form:** Shape A runs and gives `k1`. A second input `k2` reaches A and B by
  a channel I is not on: shares over routes that avoid I (`K40`), or an
  exchange in person, for which no row exists
  (`docs/arcs/crypto-primitives-arc.md:208`). The meeting key is one `E216`
  edge, or `K11`'s combiner, over `k1` and `k2`, with both transcripts in the
  context.
- **Costs:** everything `K40` costs. That includes a second path that does not
  pass through I, and that path must be shown disjoint without naming anyone,
  which FD-119 §4 found no source for. It also needs `K11`'s combiner, which is
  unrun. Against I, the key now holds unless I also controls or reads the
  second channel, and an active I is caught because the parties' keys
  disagree. I still learns the meeting. The candidate the brief raised, I
  delivering a share it chose blind and a final key combining a second input I
  never sees, is this shape. That form is **the tree's own**. No pinned source
  holds it (FD-115 §4). The KDF-of-two-inputs idea is recalled from hybrid key
  exchange and is unpinned, owed to `KS7`. Over symmetric links where I is the
  only path, no such `k2` exists, because every bit between A and B passes
  through I.
- **Forbids:** a passive or active I alone learning the key. It does not
  forbid I learning the meeting.

### Shape C: I as introducer to a public-key exchange

- **Form:** A and B run a KEM exchange (`K10`). I authenticates each party's
  public key to the other under the link keys, which is `K42`'s Shape B with
  `via intermediary`. This is the pinned public-key variant, in which the
  server never sees the key (DS81:233).
- **Costs:** a KEM at a per-pairing position, which requirement 7 admits
  (`.planning/REACH-MODEL.md:509`), about 1.1 KB of ciphertext beside a
  1.2 KB key (`docs/arcs/crypto-primitives-arc.md:208`, `K7` cell, ST). It also
  makes a second KEM consumer, against `:627`'s *"Not too focused on a
  kem-like"*. It hides `k` only from a passive I. An active I substitutes both
  public keys, since I is the one authenticating them.
- **Forbids:** a recording I reading `k`. It does not forbid an active I, and
  it does not forbid I learning the meeting.

### Shape D: A chooses the key and I re-wraps it

- **Form:** Shape A with the draw moved to A. A seals `k` to I, and I re-wraps
  it for B.
- **Costs:** it moves the draw from I to A. I still sees `k`, so the trust is
  unchanged. It saves I nothing that matters, and it makes A's draw run at a
  per-message-creation position, where `E215` admits no draw.
- **Forbids:** nothing that Shape A allows.

### They compose

Shape A is the element. Shape B adds an input to Shape A, and that input is
`K40`'s and `K11`'s to build. Shape C replaces Shape A's symmetric key with a
KEM and is a different row's solve. No shape reduces what I learns about the
meeting. That is the row's stated limit, and FD-115 §4 found no published
form that removes it.

## 5. The call

- **Chosen: Shape A as this row's element. Its output carries the rung
  `via intermediary`, and whether that rung meets the canonical profile is
  put to the author.** The reasons:
  - It is the published solve (NS78:282; DS81's three messages), and FD-115
    shows that every published symmetric form leaves I knowing the meeting and
    holding the key. Shapes B and C cost a second channel or a KEM and still
    leave I knowing the meeting.
  - The link counters the tree already designs (`K47.md:249-252`, `K30`)
    remove the clock and cache costs that FD-115 prices, at DS81's message
    count.
  - Shape B is `K40` plus `K11` with Shape A's output as one input, so it adds
    no mechanism to this row. Shape C is `K42`'s Shape B over `K10`.
  - Shape D moves a draw to a position where `E215` refuses it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | **What a key from one intermediary is worth in the canonical profile** | NEEDS-AUTHOR | below |
| 2 | The exchange's form | RESOLVED | Shape A: NS78:282 for I drawing the key; DS81:156 for three messages; `records/author-calls.md:639` for the duplex; `E207`'s `x-wrap` |
| 3 | Freshness | DEFERRED(`K30`) | the link counter and window, `docs/arcs/parts/crypto-primitives-K30.md:270-275`; the counter across a restart is `records/author-calls.md:682`, unanswered here |
| 4 | Who draws | RESOLVED | I, at a per-ceremony position, through `E215` (`docs/elements/catalog.md:664`). Shape D is refused at A's per-message position |
| 5 | What I learns and holds | RESOLVED as a limit | link handles `a` and `b`, the peer handle, the time and `k`. FD-115 at `records/findings.md:4057`: bounded by what it is told and never by what it learns of the meeting |
| 6 | Requirement 6: what I is told | RESOLVED | route-local link handles and an opaque peer handle A chooses, with no principal. `K17`'s census reads the module (`docs/arcs/parts/crypto-primitives-K17.md:53`) |
| 7 | The rung on `k` | RESOLVED in form, DEFERRED for the carrier | `via intermediary` from `K42.md:276`, composing at the weaker under `records/author-calls.md:616`. The grade carrier is `:616`'s |
| 8 | Blinding I to the key | DEFERRED(`K40`, `K11`) | Shape B; `docs/arcs/crypto-primitives-arc.md:563`, `:212`; research `KS7` |
| 9 | Hiding the meeting from I | limit | no shape here reduces it; FD-115 §4 |
| 10 | Key confirmation | RESOLVED | the first message under `k` confirms it implicitly; freshness does not rest on it, unlike NS78's (1.4) and (1.5) at `records/findings.md:4048` |
| 11 | The wrap AEAD | DEFERRED(`K19`) | `docs/arcs/crypto-primitives-arc.md:220`, open |
| 12 | The translation of NS78 and DS81 | owed under requirement 1 | a `translate` run against the pins NS78 and DS81; §6 |

**Question 1, in plain words.** A and B can get a key from a friend they both
trust. That friend always learns that they met and always holds their key,
and no published symmetric fix changes that (FD-115). **Options.**
(a) Accept it: the key is typed `via intermediary` and serves wherever the
profile admits that rung. (b) Only as one input: in the canonical profile the
brokered key counts only when combined with a second input I never sees, sent
over routes that avoid I (`K40`), so I learns the meeting but not the key.
(c) Add a public-key step: I only vouches for each party's KEM key, so a
recording I cannot read the key, but an I that lies still can, and it adds a
KEM consumer that `:627` keeps out of focus. **The session's lean,** for the
author: (b) as the canonical minimum, because the canonical profile goes most
hardened (`records/author-calls.md:605`) and `:627` centres secured routes,
with (a) as a lighter profile's named rung. The element is Shape A under every
option, and only the profile minimum moves. `status: blocked`.

## 6. The mint packet

- **Elements:** one. The request, the two wraps, their shared context and the
  receive at B constrain each other, since each wrap's context frames the
  request. Shape B's combination is `K40`'s and `K11`'s. The translation is a
  requirement-1 artifact and is not an element.
- **Band:** `UNASSIGNED`. The arc reserves none, so the mint takes the next
  free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Key distribution through a relationship: an intermediary each party shares a link key with draws a fresh key and wraps it to both, and the key carries the intermediary as its rung.** Three messages: a request under the A–I link, two x-wrap seals under the two link keys at each link's next counter, and the ticket forwarded to B, each wrap's context framing both link handles, A's opaque peer handle and the direction. Freshness is the link's receive window, so a ticket replayed after its key leaked is refused with no clock. The key enters through E214's receive exit as a new root, typed via intermediary, composing at the weaker. The intermediary learns the meeting and holds the key, and nothing here hides either. | decision | OURS | Not built | Needham-Schroeder 1978 (NS78); Denning-Sacco 1981 (DS81); RFC 4120 (RFC4120) | SH |`
- **Ledger row:**
  `| E<NN> | relaykey | design | key distribution through an intermediary: request, two x-wrap seals at each link's counter with the pair framed in context, ticket receive at the window, the key rooted through E214 typed via intermediary | E207, E214, E215, E208 | SH |`
- **The gate,** one native judge on `E208`'s floor, each check with its
  mutant:
  1. A round trip: A and B open the same `k`. Mutant: B's wrap sealed under
     A's link key, which B's open refuses.
  2. Pair binding: B's wrap for `(a, b)` presented as a wrap for `(a, c)`
     fails. Mutant: the peer handle left out of the context.
  3. DS81's replay: a ticket presented a second time, after its `k` was handed
     to the attacker, is refused at B's window. Mutant: the window check
     dropped.
  4. Direction: A's wrap fed to B's open fails. Mutant: the direction left out
     of the context.
  5. Negative compile: a `k` typed `via intermediary` handed where the profile
     requires `in-person` or `routes` fails to load. Mutant: the rung
     forgotten at the receive exit.
  6. Negative compile under `K17`: a principal type in the module is refused.
     Mutant: a `user` field on the request.
- **Waits on:** Q1; `K19` for the AEAD; `K30` for the counter and window;
  `E207`, `E214`, `E215` and `E208` built; the grade carrier of
  `records/author-calls.md:616` for check 5, with `via` as a closed sum until
  then.
- **Size:** two new files and one line. `lib/crypto/relaykey.chiral` is about
  80 lines: the request and the wrap context at about 25, I's step at 20, the
  receive at 15 and the rung at 10, plus framing. This is scaled from `K42`'s
  60-line estimate for a module of the same kind
  (`docs/arcs/parts/crypto-primitives-K42.md:354-361`), with one extra
  message. The judge is about 140 lines. There is one `run_phase` line, whose
  number is the suite owner's. All figures `unmeasured`.
- **Rows this run would add, and did not:**
  - `records/author-calls.md`: Q1, appended at the end;
  - the arc: a translation row for NS78 and DS81 under requirement 1;
  - a bank for key distribution, shared with `K40`, `K42` and `K50`'s owed
    banks.
- **Research owed:** `KS3` is answered by FD-115. Still owed: a run that pins
  Otway-Rees, Yahalom and Neuman-Stubblebine, and that answers whether any
  published protocol uses a persistent per-link counter for a brokered key's
  freshness, which is Shape A's own reading. `KS7`
  (`docs/arcs/crypto-primitives-arc.md:212`) is owed for Shape B's combiner.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K11`, `K12`, `K17`, `K19`,
  `K30`, `K40`, `K42`, `K47`; `E207`, `E208`, `E214`, `E215`, `E216`;
  `records/findings.md` FD-115, FD-117, FD-119.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
