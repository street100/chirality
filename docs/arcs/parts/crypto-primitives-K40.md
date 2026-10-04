---
row: crypto-primitives/K40
arc: crypto-primitives
title: shares over disjoint routes: a fresh key reaches a party that shares nothing with the sender as shares over disjoint ceremonial routes, recombined at the far end, so corrupt routes up to a bound learn nothing and change nothing. The published solve is perfectly secure message transmission, Dolev, Dwork, Waarts and Yung, 1993, information-theoretic at `n ≥ 2t + 1` disjoint paths with at most `t` corrupt, `records/author-calls.md:627`. That bound holds for paths that run both ways, and one-way paths need `n ≥ 3t + 1`, both from memory and unpinned. Against paths that only read, XOR shares over `t + 1` paths suffice, since one unread share is a pad. It assumes the sender can show the paths disjoint without naming anyone on them, requirement 6, and it consumes `native-protocol/N7`'s Shamir over GF(256), `docs/arcs/native-protocol-arc.md:66`. No hardness assumption enters. The refinement puts secured routes through relationships at the centre of the shared-secret problem, beside the in-person seed. Research owed: `KS2`
kind: primitive
origin: new
req: 1, 6
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K40: shares over disjoint routes

The roster row's full cell is in the frontmatter `title` and at
`docs/arcs/crypto-primitives-arc.md:563`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a sender and a recipient who share no key end up holding one
  fresh key. The sender splits the key into `n` shares and sends each over its
  own wire. The recipient rebuilds the key from what arrives. Up to `t` wires
  that read learn nothing about the key, and up to `t` wires that alter their
  share change nothing in the rebuilt key. The recipient either gets the
  sender's key or refuses. It never gets a wrong key silently. No hardness
  assumption enters, and nothing in the module names a party.
- **Serves:** requirement 6 of [[arcs/crypto-primitives-arc]], *"Nothing in this
  arc names a user."* (`docs/arcs/crypto-primitives-arc.md:142-144`), which
  bounds how the wires are given to the module. Also requirement 1, *"Every
  primitive here is a translation before it is a module."* (`:98`). These are
  the row's own `1, 6` (`:563`). It also reads requirement 4, through the
  draws the split spends, and requirement 8, through the share's split index.
  Both are carried by elements already minted (E215, E214) and are listed in
  §6, not claimed here.
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04 against the working tree at `6c3222c`.

- **Bank:** no bank covers secret sharing. The K59 design found this
  (`docs/arcs/parts/crypto-primitives-K59.md:47-51`), and this run's search
  agrees. The nearest is [[banks/evidence-and-split]]. Its tier ladder names
  **T2**, plain Shamir, as *"the warning case"*: secrecy with no integrity
  (`docs/banks/evidence-and-split.md:56-59`, `:160-161`). It describes the
  split-role's substrate as *"containment + independence + verdict"* (`:73`).
  K40 needs exactly that independence across wires, and the tree does not
  supply it. Sharing is one kernel plus routed carriers, so this row builds no
  bank, on the K59 design's ground.

**The shards.**

| what exists | where | rung | reached by |
|---|---|---|---|
| Shamir over GF(256): split and join at zero, refusals as values | E220 (`docs/elements/catalog.md:669`, `docs/elements/ledger.md:491`); SPEC `audited` (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:6`); built by `native-protocol/N7` (`docs/arcs/native-protocol-arc.md:66`) | DESIGNED. `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral` and no Shamir module (`ls lib/crypto/`) | nothing |
| the robust join: seal verdicts as erasures, errors decoded within `⌊(m − k)/2⌋`, every index named | `docs/arcs/parts/crypto-primitives-K61.md:202-218` (Shape B), `:261-267` (the call) | DESIGNED, `status: blocked` (`:8`) on VSS scope, `records/author-calls.md:709`, `unreviewed`. The element does not depend on that answer (`K61.md:300-301`) | nothing |
| `sh-agree`: detects one bad share among `k + 1`, does not name it | `docs/examples/N07-shamir-gf256.md:285` | DESIGNED, example only | nothing |
| refresh and re-issue over E220; shares of zero for separate holders deferred to `N8` and K40 | E221 (`docs/elements/ledger.md:492`); `docs/elements/specs/E221-shares-refreshed-re-issued-over-SPEC.md:408-409`; K62 Q2 (`docs/arcs/parts/crypto-primitives-K62.md:291`) | DESIGNED | nothing |
| the share's split index as an erased brand | E214 (`docs/elements/catalog.md:663`, `docs/elements/ledger.md:485`) | DESIGNED | nothing |
| the draws: the row *"a fresh key sent as shares over disjoint routes (`K40`)"*, drawn *"per split"*, *"the key, plus `t` pads of its length for XOR shares"* | `docs/arcs/parts/crypto-primitives-K18.md:261`; E215 (`docs/elements/ledger.md:486`) | DESIGNED | nothing |
| the split store, the wire encoding of a share and its index | `native-protocol/N8` (`docs/arcs/native-protocol-arc.md:67`) | open, *"not started"* | nothing |
| disjointness checked over declared axes, not over the truth: `leg2-disjoint?`, `prov-disjoint?` | `lib/evidence/ddc.chiral:65-93` | IMPLEMENTED, for compiler provenance legs | the DDC driver (`:138-139`). It is a precedent for the form only: a check over attributes each leg declares |
| the ceremonial route: one route key *"shared by everyone on the route"*, payload *"sealed end to end"* | `.planning/REACH-MODEL.md:226-228` | design note, agent tier | no row; `K43` (`docs/arcs/crypto-primitives-arc.md:566`) |
| per-pairing and per-ceremony positions, public-key work at each | `.planning/REACH-MODEL.md:509-510`, `:578` | design note | the arc reads them under `:627` as leaving wherever relays are paired (`docs/arcs/crypto-primitives-arc.md:597-606`) |
| the roster: K40 consumes `N7`; the seam table puts K40 and K41 on the shared-secret problem, with the in-person seed holding no row | `docs/arcs/crypto-primitives-arc.md:611`, `:646` | roster | — |

**Prior art, pinned.** Four `FD` rows bear on the row. Each one was re-read
for this run.

- **FD-119** (`records/findings.md:4101-4114`), `KS2`'s answer, at DDWY93,
  KS08PSMT, PCABSR08, DW02PSMT, ITC23PSMT and FFGH07.
  - *Bounds* (`:4105`). One-way needs `n ≥ σ + 2ρ + 1`, which is `3t + 1`
    at σ = ρ = t (DDWY93:811). Two-way needs `n ≥ max{σ + ρ + 1, 2ρ + 1}`,
    which is `2t + 1` (DDWY93:116-117). Secrecy against readers alone needs
    `σ + 1` either way (DDWY93:842). The one-round case is Reed-Solomon
    decoding of the shares (KS08PSMT:128).
  - *Containment* (`:4105`). The bounds assume the corrupting wires lie inside
    the read set. If readers and corrupters are separate parties who
    coordinate off-wire, the bound rises by up to ρ (DDWY93:133).
  - *Rounds* (`:4107`). At `2t + 1` there are two rounds at least, and the
    two-round protocol begins with the receiver (DDWY93:121).
  - *Bandwidth* (`:4109`). At `2t + 1`, two rounds cost 6n, then 5n, then
    2(1 + o(1))n times the secret's length, against a 2n lower bound
    (ITC23PSMT:19-22, :78-79). One-way at `3t + 1` is O(nℓ) (PCABSR08:657).
  - *Disjointness* (`:4111`). **Not found.** Every source takes the wires as
    given (DDWY93:45). A node shared by several paths is one wire
    (PCABSR08:290). The adversary is assumed to know the whole graph
    (DW02PSMT:143).
- **FD-109** (`records/findings.md:3879-3887`). Reed-Solomon decoding corrects
  `e` bad shares of a degree-`t` polynomial among `n` iff `n ≥ t + 1 + 2e`
  (RSS12:336, :341). At `e = t` this is `n ≥ 3t + 1`: the one-round PSMT
  bound and plain Shamir's robustness bound are the same number. So the
  one-way solve is E220's split plus K61's decoder. Neither needs a new
  mathematical object.
- **FD-115** (`records/findings.md:4044-4057`). A symmetric intermediary is
  told both identities in the clear, generates the key, and holds it. No
  published fix hides either (NS78:269, :282; RFC4120:1259-1260, :854). Its
  bearing names K40 as the route that removes the key-holding party (`:4057`).
- **FD-117** (`records/findings.md:4072-4085`). No pinned route model gives a
  sender symmetric keys with hops it has not keyed by public-key work. The
  paired designs, Turtle and Freenet's darknet, key each link between two
  friends out of band and forward hop by hop (TURTLE05:17; PITCHBLACK07:137).
  A share on such a route is read in the clear by every relay on it.

**Precedents not found or not pinned.** These are owed, and §6 lists them.

- How a sender learns topology. The partial-knowledge model of Pagourtzis,
  Panagiotakos and Sakavalas was seen as abstracts only (FD-119 `:4111`).
- Multipath key reinforcement in sensor networks (Chan, Perrig and Song,
  2003). From memory and unpinned. It is the nearest deployed form of this
  row I know of, and no run has searched for it.
- Key confirmation after a PSMT transfer. No query was run.

## 3. The delta

Subtract §2. The mathematics is designed: E220 splits, and K61's join corrects
`⌊(m − k)/2⌋` errors and names every index. FD-109 shows that the one-round
bound is that join's bound at `e = t`. Five things are still missing.

1. **The wire as a typed input.** No form takes `n` wires and a corruption
   bound `t`, refuses a wire set below the bound for its adversary (`3t + 1`
   one-way, `t + 1` readers alone), refuses a handle that appears twice, and
   puts share `i` on wire `i`. E220 takes a share count and returns a list
   (`docs/elements/catalog.md:669`). It knows nothing of where a share goes.
2. **The link seal's verdict as an erasure.** On a relationship wire, each
   share rides under a link key (FD-117, TURTLE05:17). A share altered off the
   relay fails that seal and becomes an erasure. A relay that alters the
   share itself re-seals it validly, and that share is an error. K61's Shape B
   takes both kinds. What is missing is a row that names the link seal as the
   verdict's producer. In K61 the producer is the custody compartment.
3. **Key confirmation.** Below `3t + 1`, or with corrupters outside the read
   set (DDWY93:133), a transfer can rebuild a wrong key with no refusal. A
   first exchange under the rebuilt key, a `K19` tag both ends check, turns
   that into a refusal. Nothing states that step for K40.
4. **Where the wires come from, and what disjointness means.** This item is
   new, and no published source covers it (FD-119 `:4111`). The guarantee
   counts parties, not paths. A party that sits on two wires is one wire
   (PCABSR08:290). It reads both shares, so `n` falls by one and `t` is spent
   twice. An endpoint can check distinctness only over what it holds: its own
   link keys. That is enough for a wire of length two (sender → contact →
   recipient). Each endpoint sees that its `n` shares crossed `n` of its own
   links. It is not enough for a longer route, because the inner relays are
   unknown to both ends. Checking at length two, though, tells each of the
   `n` contacts that the sender is reaching the recipient. That is K41's
   disclosure (FD-115) multiplied by `n`, with no party holding the key.
   Requirement 6 bounds the module, so the module takes opaque handles. Which
   wire source a profile links, and what the contacts may learn, is a choice
   between costs no document makes.
5. **What K40 is not.** K61's VSS call holds VSS *"until a row names a
   distrusted dealer (… `K40`'s routes)"* (`records/author-calls.md:709`). K40
   names none. The dealer is the sender, and the sender chooses the key in any
   case, so an inconsistent dealing gains it nothing over a key it could have
   chosen. Confirmation does not catch a dishonest sender, which can tag
   whatever the recipient will rebuild. What such a dealing can do is make the
   join name an honest wire as corrected, so a corrected index names a share
   and not a culprit. PSMT is error correction over the wires, not VSS
   (`K61.md:177-179`). K62 Q2 defers shares of zero for separate holders to
   K40 (`K62.md:291`). K40 holds no standing split. The key is rebuilt once,
   at transfer, so no refresh arises here, and that deferral belongs with
   `native-protocol/N8` alone.

**Verdict:** a real delta. Items 1 to 3 form a thin element over E220 and
K61's join. Item 4 is the row's own problem, and §5 hands it to the author.
Item 5 corrects two deferrals that point here.

## 4. The shapes

The tree settles the inner mathematics: Shamir, Lagrange at zero, and
Reed-Solomon decoding (E220; K61; FD-109). Two things are open: the
adversary each shape tolerates, and the number of rounds.

### Shape A: one round, `n ≥ 3t + 1`, Shamir of degree `t` plus robust join
- **Form:** the sender draws `t` coefficient bytes per key byte (E215), splits
  under E220 at threshold `t + 1`, and sends share `i`, with its index, on wire
  `i` under that wire's link seal. The recipient passes each arrival and its
  seal verdict to K61's join. That join returns the key with the erased and
  corrected indices, or refuses. A `K19` tag under the rebuilt key, sent on
  first use, confirms it. The module refuses `n < 3t + 1` and a repeated wire
  handle as values. It takes handles as opaque link bindings (E214) and no
  party type.
- **Costs:** one message per wire. `nℓ` bytes plus `n` index bytes, which is
  132 B for a 32 B key at `t = 1`, `n = 4` (arithmetic, PCABSR08:657's O(nℓ)).
  `tℓ` drawn bytes, the count `K18.md:261` already states. One decode at K61's
  cost. It needs `3t + 1` wires, which is four for `t = 1`.
- **Forbids:** a rebuilt key that differs from the sent one while at most `t`
  wires misbehave and corrupters lie inside the read set (DDWY93:811;
  RSS12:336). Every read of the key by `t` or fewer wires (Shamir's threshold,
  SHAMIR79:97-99 via E220). It does not forbid a corrupter outside the read
  set adding up to `t` to the bound (DDWY93:133), and the confirmation tag
  turns that case into a refusal.

### Shape B: two rounds, `n ≥ 2t + 1`, recipient first
- **Form:** a published two-round PSMT. The recipient sends first on each of
  `2t + 1` wires and the sender answers (DDWY93:121; Kurosawa-Suzuki at 6n,
  then 5n, then ITC23's 2(1 + o(1))n, ITC23PSMT:19-22, :78-79). It is a new
  protocol module with state carried across the two rounds.
- **Costs:** a round trip, and 2n to 6n times the key's length. A recipient
  that speaks first must already know someone wants to reach it, and must hold
  `2t + 1` routes back (FD-119 `:4114`). For a party that shares nothing, the
  sender has to signal it first by some other channel. Translating it needs
  KS08PSMT and ITC23PSMT read in full. Spini-Zémor is unpinned.
- **Forbids:** the same as A, at `t` fewer wires: three for `t = 1`, against
  A's four.

### Shape C: readers only, `n ≥ t + 1`, plus key confirmation
- **Form:** XOR shares, or E220 at threshold `n`, one per wire. No
  correction. The `K19` confirmation tag detects an altered share, and the
  transfer is retried on other wires with a fresh key and fresh pads. A retry
  of the same key would let readers gather shares across attempts, beyond `t`.
- **Costs:** `(t + 1)ℓ` bytes, one round, two wires for `t = 1`. Nothing to
  decode.
- **Forbids:** a read of the key by `t` or fewer wires (DDWY93:842). It does
  not forbid a single corrupt wire denying every transfer it touches, and it
  cannot name which wire did it.

### Where the wires come from (item 4)

This lies outside the module, which takes handles. Each shape above takes its
wires from one of these sources:

- **W1, mutual contacts.** Each wire is a relationship both ends already hold:
  sender → contact → recipient. Each end checks distinctness against its own
  link keys, in the form of `prov-disjoint?` (`lib/evidence/ddc.chiral:88`).
  Two keys held by one party are two corrupt wires, which `t` counts. Costs:
  every contact learns that the sender is reaching the recipient, `n` times
  FD-115's disclosure. The pair needs `3t + 1` mutual contacts under A.
- **W2, longer routes.** Each wire is a route through relationships of any
  length. Only the last relay knows the recipient. Costs: no endpoint can
  check that two routes share no relay, so an overlap silently takes one wire
  out of the margin. The bound becomes a declaration (FD-119 `:4111`).
- **W3, recipient-published routes.** The recipient publishes `n` introduction
  routes whose first hops are its own links, in the shape of
  `.planning/REACH-MODEL.md:232-247`. The recipient can check that its own
  ends are distinct. The sender's ends are unchecked, and the routes are
  public. This is how Shape B's recipient would speak first.

**Does the tree settle it?** It settles the inner form only. No document picks
an adversary, a round count or a wire source for K40.

## 5. The call

- **Chosen: Shape A** for the module. It is the hardened form, since it
  corrects as well as hides, and it is one round. It is also the only shape
  whose whole mathematics is already designed: E220's split and K61's join at
  `e = t`, with FD-109's bound equal to FD-119's. Shape C can be linked by a
  lighter profile, because its split is A's split at threshold `n` and its
  check is A's confirmation tag. Shape B is held. It costs a round trip and a
  prior signal to the recipient in order to save `t` wires, and it needs a
  protocol module no row holds. The wire source is the author's (Q1).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the wires come from, and who may learn that the two parties met: W1, W2, W3, or a profile choice among them | **NEEDS-AUTHOR** | §3 item 4. No published source says how a sender learns its paths are disjoint (FD-119 `:4111`), and a relationship on two routes collapses them (PCABSR08:290). W1 is checkable and tells `n` contacts about the meeting. W2 tells fewer parties and is unchecked. Requirement 6 keeps the module out of the choice. Text below |
| 2 | The adversary the canonical profile assumes: corrupting wires (A, `3t + 1`) or readers alone (C, `t + 1`) | RESOLVED: A canonical, C a lighter profile's option | *"most hardened for canonical but coded so confgurable"* (`records/author-calls.md:625`); factors always required and canonical *"most hardened"* (`:605`). Requirement 9 sets a guarantee's minimum by profile (`docs/arcs/crypto-primitives-arc.md:1159-1160`) |
| 3 | One round or two | RESOLVED: one (Shape A); B held | B's recipient must speak first (DDWY93:121), which needs a channel to a party that shares nothing (FD-119 `:4114`). A reuses E220 and K61. B returns only if a measured profile cannot reach `3t + 1` wires, and that needs a roster row, which this run does not open |
| 4 | The value of `t`, and `n` above the bound | RESOLVED: arguments; the value is the profile's | requirement 9 (`docs/arcs/crypto-primitives-arc.md:1159`). The module refuses `n < 3t + 1` as a value. It does not choose `t` |
| 5 | The join and its bound | DEFERRED(`crypto-primitives/K61`) | K61's Shape B, verdicts in, `⌊(m − k)/2⌋` errors (`K61.md:202-218`, `:273`). K61's block (`records/author-calls.md:709`) is on VSS scope, which its element does not depend on (`K61.md:300-301`) |
| 6 | The split and its field | DEFERRED(E220) | `docs/elements/catalog.md:669`; built by `native-protocol/N7` |
| 7 | Key confirmation: the tag, its domain, its length | DEFERRED(`crypto-primitives/K19`; `K23`, E207; `K27`, E212) | the one keyed mode (`records/author-calls.md:639`); a 16 B tag under `:637`'s rule for anything an attacker gathers pieces of |
| 8 | The link seal whose verdict marks an erasure | DEFERRED(`native-protocol/N8`; `crypto-primitives/K19`) | the wire's seal and the share's encoding on it (`docs/arcs/native-protocol-arc.md:67`). K40 reads the verdict only |
| 9 | A share indexed by its split | DEFERRED(E214) | the brand refuses shares of two splits at load (`docs/elements/catalog.md:663`) |
| 10 | The draws | DEFERRED(E215) | `tℓ` bytes per transfer, `docs/arcs/parts/crypto-primitives-K18.md:261` |
| 11 | Does K40 name a distrusted dealer, which `records/author-calls.md:709` option (c) waits on | RESOLVED: no | §3 item 5. The dealer is the sender, which chooses the key anyway, so an inconsistent dealing gains it nothing. Confirmation does not catch it. Such a dealing can only make the join name an honest wire, so a corrected index is never read as blame. `:709` stays open and unanswered here. This row only removes itself from option (c)'s list |
| 12 | Shares of zero for separate holders, deferred here by K62 Q2 and E221's SPEC | RESOLVED: not K40's | K40 rebuilds the key once and holds no standing split (§3 item 5). The deferral belongs with `native-protocol/N8` alone. Owed as drift in `K62.md:291` and `E221 SPEC:408-409` |
| 13 | Position on the path (requirement 7) | RESOLVED: per pairing | it runs once per relationship formed, where `.planning/REACH-MODEL.md:509` allows public-key work, and it uses none |
| 14 | The translation (requirement 1) | owed: one `translate` run over DDWY93's one-way protocol and KS08PSMT's one-round form | requirement 1 (`docs/arcs/crypto-primitives-arc.md:98`). `docs/translations/shamir-gf256.md` covers the split and not the transfer. Whether that is one artifact or two is the `translate` run's call |
| 15 | Constant time | DEFERRED(`crypto-primitives/K54`) | decoding branches on which shares agree, as K61 Q15 states (`K61.md:285`) |

**NEEDS-AUTHOR, Q1, put plainly.** *Where do K40's wires come from, and who may
learn that the two parties met? The sender splits a fresh key into n shares and
sends each over its own wire. The guarantee holds only if no single party sits on
two wires: a party on two wires reads two shares, and the published results
count it as one wire. No published source says how a sender can know its wires
are separate; every one assumes it. Options: (a) mutual contacts. Each wire is
one person both parties already have a relationship with. Each end can check the
wires are separate against its own keys, and nobody is named in the crypto, but
every one of those n contacts learns that the sender is reaching the recipient,
which is the same thing K41's single go-between learns, now n times. With none
holding the key, it takes 4 mutual contacts to survive 1 bad one. (b) longer
routes through relationships. Only the last relay on each route learns who the
recipient is, but nobody can check that two routes don't share a relay, so the
guarantee becomes an unchecked declaration and one shared relay quietly uses up
the margin. (c) both, as profile choices: (a) for the canonical profile and (b)
for a lighter profile, labelled as unchecked. Recommended: (c). (a) is the only
option whose guarantee can be checked, and canonical goes most hardened
(`records/author-calls.md:625`).*

## 6. The mint packet

- **Elements:** one, the transfer and its gate. That covers the wire set and
  its refusals, the split onto wires, the join over verdicts, and the
  confirmation step. The refusal bound and the join's decoding bound constrain
  each other (`3t + 1` is the join's `t + 1 + 2e` at `e = t`), so they mint as
  one, on K61's ground (`K61.md:305-309`). Shape B is not in it. The wire
  source is not in it either. It is Q1's, and it sits outside the crypto
  module under requirement 6.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md`, the bundle's header). The next free
  number is taken tree-wide. E221 is the highest at
  `docs/elements/catalog.md:670`.
- **Catalog row:**
  `| E<NN> | **A fresh key over n wires: the sender splits it at threshold t + 1 and puts share i on wire i under that wire's link seal; the recipient joins over the seal verdicts and the shares, correcting up to t altered shares, and confirms the rebuilt key with one tag before use. Wires are opaque link handles; a set below 3t + 1 or a repeated handle is refused as a value.** No hardness assumption: one-round PSMT at n ≥ 3t + 1, which is Reed-Solomon decoding of Shamir shares at e = t. A lighter profile links the readers-only form at n ≥ t + 1, detect-only. Mutants: a wire set of 3t accepted, a repeated handle accepted, a join that uses a share whose seal failed, a wrong key returned without the confirmation tag failing, and t + 1 altered shares rebuilding a key | primitive | Dolev, Dwork, Waarts, Yung 1993 (DDWY93:811, :842); Kurosawa-Suzuki (KS08PSMT:38, :128); RSS12:336 via FD-109; FD-119 | SPEC | No transfer exists. E220 splits and K61's join (designed, unminted) decodes; this binds them to wires, refuses below the bound and confirms the key. Where the wires come from is an author call (records/author-calls.md, row owed). Built beside E220 by native-protocol/N7 | SH |`
- **Ledger row:**
  `| E<NN> | share-transfer | design | a fresh key over n opaque wires: split at t + 1 under E220, share i on wire i, K61's join over link-seal verdicts, a K19 confirmation tag, refusal below 3t + 1 (t + 1 readers-only on a lighter profile); its native gate holds the bound at t = 1 (n = 3, 4, 5) and five named mutants | E220, E214, E215, E208, K61, K19, N7, N8, K54 | SH |`
- **Size:** about 60 to 120 lines of module and 150 to 250 lines of judge and
  fixture. Basis: the module is a wrapper with a wire-set type, two refusals,
  a map from shares onto wires, a call to K61's join and one tag check. K61
  estimates its own join at 80 to 150 lines (`K61.md:316-323`). The judge
  follows K61's and the K59 design's probe sizes (`K59.md:324-325`). One `lib/`
  file, or a section of K61's module, which the SPEC chooses. Not measured by
  probe in this run.
- **Waits on:** Q1, for the canonical profile's wire source. The module does
  not wait on it, since its handles are opaque, so the SPEC may proceed with
  Q1 open. It also waits on E220's module (`N7`), K61's element (unminted,
  blocked at `records/author-calls.md:709`), `K19`'s tag, and E208's floor.
- **Owed outside this file.** Nothing is written here, because this run's
  write surface is this artifact alone.
  - An author-calls row for Q1. Written since: `records/author-calls.md:720`,
    `unreviewed`.
  - Drift in the K40 cell at `docs/arcs/crypto-primitives-arc.md:563`. *"both
    from memory and unpinned"* is now pinned by FD-119. `2t + 1` needs two
    rounds with the recipient first, which the cell does not say. The
    containment assumption and the 2n to 6n bandwidth are not stated.
  - The `:709` row's option (c) lists K40's routes as a distrusted dealer, and
    Q11 finds none.
  - K62 Q2 (`docs/arcs/parts/crypto-primitives-K62.md:291`, again at `:264`
    and in its ledger row at `:324`), the E221 SPEC residue
    (`docs/elements/specs/E221-shares-refreshed-re-issued-over-SPEC.md:408-409`)
    and E221's ledger row (`docs/elements/ledger.md:492`) defer shares of zero
    to K40. Q12 returns that deferral to `N8` alone.
- **Research owed**, not blocking the mint:
  - topology knowledge for a sender: Pagourtzis, Panagiotakos and Sakavalas
    (ePrint 2014/290, 2015/243), seen as abstracts only (FD-119 `:4111`);
  - multipath key reinforcement in deployed systems (Chan, Perrig and Song
    2003, from memory), the nearest practice to W1 and W2;
  - Franklin-Wright 1998 and Sayeed-Abu-Amara 1996, cited through others and
    unread (FD-119 `:4111`). Spini-Zémor 2016 is needed only if Shape B
    returns;
  - key confirmation after a PSMT transfer: whether any published form uses
    one, and what it adds against a mixed adversary (DDWY93:133). No query
    has been run.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]],
  `docs/arcs/parts/crypto-primitives-K61.md`,
  `docs/arcs/parts/crypto-primitives-K59.md`,
  `docs/arcs/parts/crypto-primitives-K62.md`,
  `docs/arcs/parts/crypto-primitives-K18.md`, [[banks/evidence-and-split]],
  [[records/findings]] FD-109, FD-115, FD-117, FD-119.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead: `K61`, `K19`, `N7`, `N8`, `K54`.

## 7. Design audit, 2026-10-04

`pipeline-audit` at DESIGN level, at `76613b9`. **Verdict: BLOCKED.** Nothing
was minted and the status stays `blocked` while `records/author-calls.md:720`
is open.

**What holds.** Every §2 citation was opened and says what §2 says, apart from
the FIXes below. FD-109's bound at `e = t` is FD-119's one-round bound:
`n ≥ t + 1 + 2e` (RSS12:336) at `e = t` is `3t + 1`, which is DDWY93:811 at
σ = ρ = t and KS08PSMT:38, and KS08PSMT:128 names the one-round case as
Reed-Solomon decoding. K61 is a dependency on a designed roster row, and
`docs/definitions/working-discipline.md:76-83` lets a roster row be named. It
is no deferral to an unminted `E#`. The `:709` block does not reach K61's
element (`K61.md:299-301`). Q7's `K19` is a designed-but-open roster row
(`docs/arcs/crypto-primitives-arc.md:220`), so it is a legal deferral. The
tag's construction is ruled at `records/author-calls.md:639` and its length at
`:637`. Shape C as a lighter profile is grounded at `:625`, `:605` and
requirement 9, with the retry rule FIX below. The drift §6 reports is real.
The cell at `:563` still reads *"both from memory and unpinned"*. `:709`
option (c) names *"`crypto-primitives/K40`'s routes"*. K62 at `:264`, `:291`
and `:324`, E221's SPEC at `:408-409` and E221's ledger row at
`docs/elements/ledger.md:492` all defer shares of zero to K40.

**FIXes made here.**
- E221 SPEC citation `:405-409` → `:408-409`, the residue item itself.
- The K18 quote was spliced across table cells. It is now three quotes, each
  verbatim from `K18.md:261`.
- `:625`'s quote is restored to the author's spelling, *"confgurable"*.
- Shape A's bytes: `4 × 32 + 4` is 132 B, not 128 B.
- §3 item 5 and Q11 claimed that key confirmation catches a dishonest sender.
  It does not, because the sender tags its own key. The disposition stands on
  the corrected ground: the sender chooses the key anyway. A corrected index
  is now stated as never being blame.
- Shape C's retry now draws a fresh key and fresh pads. Re-sending one key
  over new wires would let readers pool shares past `t`.
- The catalog row marks K61's join as designed and unminted.
- The drift list adds K62 `:264` and `:324` and E221's ledger row, and records
  that `:720` now exists.

**FLAGs.**
- **F1, the mint waits on Q1 (blocking).** §6 says the module does not wait
  on Q1 because it takes opaque handles. That fails. The wire source decides
  the module's shape in two places. (i) The round count. Q3 rules out Shape B
  only because the recipient cannot speak first to a party that shares
  nothing. Under W1, each wire is a relationship both ends already hold, so a
  recipient-first round is available on the same wires. Shape B then saves
  `t` contacts, three for `t = 1` against four, which W1 makes the scarce
  resource. Q1 therefore reopens Q3, and with it the element's protocol
  state and its refusal bound (`3t + 1` against `2t + 1`). (ii) The handle's
  type and the gate. Under W1 a handle can carry a checkable distinctness
  witness: each end checks it against its own link keys, in the form of
  `prov-disjoint?`. Under W2 the same handle is an unchecked declaration. Q1's
  option (c) labels W2 unchecked, and a label that a requirement can refuse
  is a type distinction carried in the handle. So is the mutant *"a repeated
  handle accepted"*, which W2 cannot detect where one relay sits under two
  handles. The catalog row, its mutants and the refusal bound therefore all
  move with Q1. Question for the author, through `:720`: *"Does the wire source
  you pick for K40 also fix whether wires can carry a reply (W1, two-way, so a
  two-round transfer at 2t + 1 wires is open) and whether a wire carries a
  checked or a declared distinctness, so that both are part of K40's element
  rather than a profile choice outside it?"*
- **F2, owed research beside F1 (non-blocking).** Key confirmation after a
  PSMT transfer has no pinned precedent (§2), so no query has been run. Shape
  C rests on that confirmation alone. This is a `research` row, not an author
  call.

**Next step.** The author answers `records/author-calls.md:720` together with
F1's question. Then a `revisit` of this design against that ruling re-decides
Q3 and the handle type, and a re-audit follows. The drift edits to `:563`,
`:709`, K62 and E221 are separate single-artifact runs.
