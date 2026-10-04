---
row: crypto-primitives/K12
arc: crypto-primitives
title: the PAKE: a short human-carried secret authenticating an exchange ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6.** One primitive serves two callers: a pairing whose output is a link secret, and a route ceremony whose output is a shared routing key. The property to state is that the construction gives an attacker one online guess instead of an offline dictionary attack, which is what lets roughly twenty bits of spoken secret authenticate a full-strength exchange. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is a strong key from a weak human channel, and the refinement rules the PAKE needed, *"We need pake"*, a row in its own right and no fallback. The session's note at the row, pin owed: a PAKE resists offline guessing against the transcript, which no symmetric construction can, so it rests on public-key mathematics, and every efficient post-quantum PAKE the session knows is built over a lattice KEM, which keeps `K7`, `K10` and `K25` in the tree for this row. It stays a solve row, and its candidates are the post-quantum constructions `KS5` reads, each assuming its KEM. The in-person ceremony with a trusted device and a full-length seed leaves no short secret to guess, and no row holds it: `docs/arcs/key-custody-arc.md:530` rosters the ceremony and never names pairing. The route-ceremony caller is sized by `K43`, and the local case, a key from a passphrase, is `K34`. Research owed: `KS5`.
kind: law
origin: new
req: 1, 4, 6, 7, 8
status: blocked
needs-author: [A1, A2]
updated: 2026-10-04
---

# crypto-primitives/K12: the PAKE: a short human-carried secret authenticating an exchange ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §6.** One primitive serves two callers: a pairing whose output is a link secret, and a route ceremony whose output is a shared routing key. The property to state is that the construction gives an attacker one online guess instead of an offline dictionary attack, which is what lets roughly twenty bits of spoken secret authenticate a full-strength exchange. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:627` and its refinement.** The problem is a strong key from a weak human channel, and the refinement rules the PAKE needed, *"We need pake"*, a row in its own right and no fallback. The session's note at the row, pin owed: a PAKE resists offline guessing against the transcript, which no symmetric construction can, so it rests on public-key mathematics, and every efficient post-quantum PAKE the session knows is built over a lattice KEM, which keeps `K7`, `K10` and `K25` in the tree for this row. It stays a solve row, and its candidates are the post-quantum constructions `KS5` reads, each assuming its KEM. The in-person ceremony with a trusted device and a full-length seed leaves no short secret to guess, and no row holds it: `docs/arcs/key-custody-arc.md:530` rosters the ceremony and never names pairing. The route-ceremony caller is sized by `K43`, and the local case, a key from a passphrase, is `K34`. Research owed: `KS5`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** two parties who share only a short secret a person carried,
  about twenty spoken bits (`.planning/REACH-MODEL.md:263-267`, ST), end one
  run holding one full-strength key, or holding nothing. An attacker who saw
  the transcript, or who ran the protocol against one side, can test **one**
  guess of the secret per run and no more, against a classical or a quantum
  eavesdropper. The key is post-quantum, and it is a root that a caller's
  label types as a link secret or a routing key. The run happens once per
  pairing or ceremony, on stall-class devices and off the message path
  (`.planning/DISPATCH-QUEUE.md:519`).
- **Serves:** the roster cell names requirement 1, *"Every primitive here is a
  translation before it is a module"* (`docs/arcs/crypto-primitives-arc.md:98`),
  and the arc counts `K12` among its translation rows (`:374`). Also
  requirement 4, *"Randomness enters through one discipline"* (`:135`), and
  requirement 7, *"Every primitive carries its position on the path"*
  (`:145`). Requirement 8, *"A keyed module's output is indexed by the key and
  the context that produced it"* (`:162`), names *"`K12`'s PAKE output"* among
  its keyed outputs (`:306`). Requirement 6, *"Nothing in this arc names a
  user"* (`:142`), applies because the published compilers put party names
  into the session id. Requirement 9's four placements (`:1159-1167`) are
  given at the end of §5.
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is
  chirality's own, post-quantum"* (`docs/goals/own-web.md:46-47`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none. A grep of `docs/banks/` for `pake` and `pairing` finds only
  two unrelated uses of "pairing" (`docs/banks/verification.md:199`, `:738`).
  `docs/banks/INDEX.md` holds no bank for keys, key agreement or crypto. This
  is a bank gap. It is reported here and left unbuilt, because this run writes
  one file, which is how `K55` and `K30` left the same gap
  (`docs/arcs/parts/crypto-primitives-K55.md`, §2). The shards are in the arc,
  the reach model, the findings and the minted crypto elements.

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| a KEM, a lattice, an ML-KEM module, a PAKE | none. `lib/crypto/` holds `chacha.chiral` (163 lines), `keccak-p.chiral` (61) and `poly1305.chiral` (245). A grep of `lib/` and `prog/` for `ML-KEM`, `mlkem` and `kyber` returns nothing | absent | nothing |
| the KEM translation, the KEM module, the lattice arithmetic | `K7` `docs/arcs/crypto-primitives-arc.md:208`, `K10` `:211`, `K25` `:226`, each `open` and `unminted`. `K10` names this row as its first consumer (`:211`) | rows only | this row |
| `KS5`'s answer | `records/findings.md:2862-2908`, FD-74, with twelve pins (`:2906`) and nine items for this design (`:2887-2897`) | measured | this row |
| no symmetric PAKE resists offline guessing, as a black-box result past Merkle's quadratic gap. A full-length shared secret escapes the bound | `records/findings.md:2866`, FD-74 §1 | measured | the in-person seed, which needs no PAKE |
| Tempo: NoIC's compiler with the seed ρ in clear, so ML-KEM runs unmodified and the password touches only H1, H2 and a 2-round Feistel | PQPAKETEMPO:35, `:950-956`; the protocol figure `:994-1044`; the oracles' ranges `:1053-1054`; UC at `:233`; the splittable KEM `:644-649` | published paper and Cortex-M4 code | nothing here |
| SMD, Tempo's constant-time hash onto the key group, which squeezes 24 bytes per coefficient and reduces mod q with no big integer, at distance 2^-180 from uniform | PQPAKETEMPO:399-404, `:406-409`, `:422` | published | nothing here |
| OQUAKE and CPaceOQUAKE: one IETF draft, individual and Informational; KemeleonNR at ML-KEM-1024; test vectors in its source; a parse slip in its text | PQPAKEDRAFT:7, `:15`, `:375-376`, `:772`; bytes and the slip at `records/findings.md:2879` | published draft | nothing here |
| CAKE, OCAKE and CHIC, each with an ideal cipher | `records/findings.md:2872-2874` | published | nothing here |
| the short authentication string, which needs no shared secret beforehand | `records/findings.md:2883`, FD-74 §4 | published | ruled out as the solve by *"We need pake"* (`records/author-calls.md:627`) |
| public-key work only per pairing and per ceremony. The PAKE row reads "per pairing, per ceremony" and "~2 round trips"; pairing is budgeted at "~2.3 KB once" | `.planning/REACH-MODEL.md:509-510`, `:521`, `:577` (ST) | DESIGNED | requirement 7 |
| an open reach question: *"how a PAKE's single online guess is rate limited, given that the limiter is the endpoint an attacker is trying to reach"* | `.planning/REACH-MODEL.md:817-818` (ST) | open | this row |
| the link secret in the encryption map: "PAKE about 1.2 KB each way, once" | `.planning/ENCRYPTION-MAP.md:72` (ST) | DESIGNED | none |
| the position law: one class per module, the most frequent it may run at | `docs/arcs/parts/crypto-primitives-K33.md:233`, Q1 RESOLVED. The row is `designed` and `unminted` (`docs/arcs/crypto-primitives-arc.md:234`). It is blocked on `records/author-calls.md:694-695`, a signed claim and a link open, neither of which is a pairing | DESIGNED | requirement 7 |
| the use labels `d-link` `0x40` and `d-route` `0x41`, 256 bits each, sourced to "`K12`'s pairing output" and "the ceremony's output" | `docs/arcs/parts/crypto-primitives-K23.md:183-184`; E207 (`docs/elements/catalog.md:656`) | specced | E216 |
| the forest roots "link: a pairing output, a root" and "route: a ceremony output, a root" | `docs/arcs/parts/crypto-primitives-K35.md:239-240`; E216 (`docs/elements/catalog.md:665`) | minted, design | E214 |
| the key-and-context index on every keyed output | E214 (`docs/elements/catalog.md:663`) | minted, design | requirement 8 |
| the randomness discipline. A draw is legal from a per-pairing, per-ceremony, per-open or off-path position. Its consumer table leaves the PAKE's count "per the scheme, owed by `KS5`" | E215 (`docs/elements/catalog.md:664`); `docs/arcs/parts/crypto-primitives-K18.md:260`, `:288-290` | minted, design | requirement 4 |
| the sponge: SHAKE256 alone, every use a label inside the message. Whether ML-KEM's own SHA3-256, SHA3-512 and SHAKE128 enter is deferred to `K7` and `K10` | E206 (`docs/elements/catalog.md:655`); `docs/arcs/parts/crypto-primitives-K4.md:317` | minted, design | this row's oracles |
| the 4 KB floor. ML-KEM-1024 needs 3,332 to 3,372 B of stack in pqm4's build, "the wall" | `records/author-calls.md:628`; `.planning/CRYPTO-TRANSLATION.md:431-433` (ST) | ruled; measured outside the tree | requirement 5 |
| one permutation, the 12-round duplex for keyed work and 24 rounds for derivation; ChaCha20 and Poly1305 stay | `records/author-calls.md:639`; `:80` | ruled | §5 Q15 |
| which security category the KEM takes | `records/author-calls.md:657`, `unreviewed`, recommending (b), per kind of site | open | §5 A1 |
| what the combiner binds, and whether a classical leg (the CPace hybrid's precondition) is built | `records/author-calls.md:659`, `unreviewed`; `K11` `docs/arcs/crypto-primitives-arc.md:212`, `open` | open | §5 Q9b |
| constant time is a primitive of its own, built last | `records/author-calls.md:660`, ruled; `K54` `docs/arcs/crypto-primitives-arc.md:1205`, `open` | ruled; row open | §5 Q2 |
| the canonical profile is the most hardened | `records/author-calls.md:605` | ruled | §5 A2 |
| the neighbours: a key from a passphrase on one machine; the relay question; the custody unlock check | `K34` `docs/arcs/crypto-primitives-arc.md:235`; `K43` `:566`; `K60` `:1255` | rows | §3 boundaries |
| the in-person ceremony with a full-length seed | `docs/arcs/key-custody-arc.md:530` rosters the ceremony and never names pairing | rows | not this row |
| scope | `docs/decisions/decision-scope.md:10`, *"the current track is self-hosting only"* | ruled | §5 |

**Prior art.** FD-74 pins every published route: five KEM compilers, one IETF
draft, an RLWE PAKE, an isogeny PAKE and the SAS. NIST *"has, to date,
produced key encapsulation mechanisms … but no PAKE"* (PQPAKEDRAFT:319-320).
Two precedents this design leans on are unpinned and returned as research in
§6: burning a code after one failed attempt (`magic-wormhole`, named for
SPAKE2 at `.planning/REACH-MODEL.md:271`, its burn behaviour from memory), and
confirming a key by its first use instead of a third flow.

## 3. The delta

Subtract §2. The research is done (FD-74). The output's labels and forest
roots are designed (E207, E216). The index, the draw discipline and the
position law are designed (E214, E215, `K33`). The hash is minted (E206).
What is missing:

1. **A construction chosen.** FD-74 §6 item 9 leaves the compiler open.
2. **The layer between the KEM and the callers**, of which no line exists:
   the password's mask over the public key, the hash onto the key group, the
   session id, the confirmation tag, the output key, and each of the
   compiler's random oracles instantiated over E206 under its own label.
3. **The short secret as a carrier.** Nothing types it, so nothing bounds the
   attempts against it. The reach model leaves that bound open
   (`.planning/REACH-MODEL.md:817-818`).
4. **The two callers inside the proof.** No published theorem gives two
   caller-facing keys from one run (`records/findings.md:2885`).
5. **The draw count and the position** that `K18`'s table and `K33` leave to
   this row.
6. **A translation first.** `docs/translations/` holds none for a PAKE, and
   requirement 1 needs one.

The lattice under it, `K7`, `K10` and `K25`, is a dependency of this row and
not part of its delta. `K34` is outside it: a key from a passphrase on one
machine has no transcript to attack. The in-person seed is outside it too,
being full length (`records/findings.md:2866`). `K43` sizes how often the
route caller runs and leaves the primitive unchanged.

**Verdict:** a real delta. One translation, then one element above a KEM
that is not yet minted.

## 4. The shapes

FD-74 §2 to §4 hold the candidates. The 4 KB floor
(`records/author-calls.md:628`), one machine (`:639`) and scope
(`docs/decisions/decision-scope.md:10`) narrow them. The tree does not settle
the shape, so the pipeline runs.

### Shape A: Tempo over unmodified ML-KEM, with the code as a linear one-time value
- **Form:** NoIC's two flows with Tempo's seed in clear (PQPAKETEMPO:35,
  figure at `:994-1044`).
  - The initiator draws a key pair and splits it into `(t, ρ)`. It masks `t`
    with the 2-round Feistel keyed by `fpkey = (fsid, code, ρ)` and sends
    `apk = (u, v, ρ)`.
  - The responder unmasks `t`, encapsulates to it, and returns `(c, tag)`.
  - Both take `key = Hkey(fsid, code, pk, apk, c, K)`. The initiator returns
    a key only if `tag` verifies.
  - H1 hashes onto the key group by SMD. H2, Htag and Hkey are E206 calls,
    each under its own label.
  - `fsid` holds the caller's label, `d-link` or `d-route`, and two fixed role
    bytes.
  - The code is a linear value that one run consumes, success or failure.
  - The output is an E214 root of `K35`'s link or route tree.
- **Costs:**
  - ML-KEM exactly as FIPS 203 publishes it, plus one added sampler, SMD,
    at H1 alone.
  - Wire at λ = 128: 1232 B out and 1120 B back at ML-KEM-768
    (`records/findings.md:2893`), 2352 B in one round trip, against the
    ~2.3 KB pairing line (`.planning/REACH-MODEL.md:577`). At ML-KEM-1024 it
    is 1616 B and 1600 B, 3216 B: this run's arithmetic from the ranges at
    PQPAKETEMPO:1054 (r of 3λ, tag of 2λ) over FIPS203:5052.
  - Cortex-M4 at ML-KEM-768, SMD at H1 only: 2.5, 3.2 and 1.9 million cycles
    to start, respond and end (PQPAKETEMPO:1366-1367). At ML-KEM-1024: 3.6,
    4.4 and 2.7 million (`:1368-1370`).
  - Proof: UC in the random oracle model, with classical oracle access.
  - No published Tempo vector is pinned, so the gate's transcripts are this
    tree's own.
- **Forbids:**
  - an ideal cipher;
  - big-integer arithmetic;
  - Kemeleon, together with its revision drift and the draft's parse slip;
  - talking to an OQUAKE peer, which no ruling asks for;
  - a retried code. A mistyped code costs a fresh code, which is the point.

### Shape B: OQUAKE per draft-vos-cfrg-pqpake-02 at ML-KEM-1024
- **Form:** the draft's protocol (PQPAKEDRAFT:1275, `:1338`), with KemeleonNR
  encoding the key (`:772`).
- **Costs:**
  - 1690 B and 1632 B, 3322 B in all (`records/findings.md:2879`), over the
    ~2.3 KB line.
  - KemeleonNR's division over a multi-hundred-byte integer, with its own
    timing hazard (PQPAKEKEMELEON:691; PQPAKETEMPO:182-184). Tempo's authors
    set the bignum form aside as *"unsuitable for application on constrained
    devices"* (PQPAKETEMPO:400-401), which is the stall-class case.
  - It fixes the category ahead of `records/author-calls.md:657`.
  - It gains the draft's test vectors (PQPAKEDRAFT:375-376) and three
    analyses of its composition (`:371-373`).
- **Forbids:** any other category, unless the draft's configuration is
  dropped, which costs the vectors. It is an individual, Informational draft
  (PQPAKEDRAFT:7, `:15`) and its text has a parse slip.

### Shape C: CHIC, the seed under an ideal cipher
- **Form:** two flows, the seed under an ideal cipher on 256-bit strings and
  the rest masked over the ring (`records/findings.md:2874`).
- **Costs:**
  - 1184 B and 1120 B, the smallest messages.
  - The seed is password-encrypted, so ML-KEM's variable-time expansion of it
    leaks a password test (PQPAKETEMPO:153; footnote 13 at `:654-658`).
    Closing that leak needs a constant-time SampleNTT inside ML-KEM itself,
    which changes `K10`.
  - The ideal cipher is a second construction, against `:639`.
- **Forbids:** an off-the-shelf ML-KEM.

### Shape D: CPace first, then a PQ PAKE (the draft's hybrid)
- **Form:** CPace's key enters the PQ run as the effective password
  (PQPAKEDRAFT:1409, `:1465-1466`).
- **Costs:**
  - an elliptic-curve group the tree lacks (`records/author-calls.md:659`)
    and a second field;
  - a second round trip;
  - a combiner order (`K11`).
  - It buys unconditional password hiding against a later break of D-MLWE
    (PQPAKEDRAFT:1424-1435).
- **Forbids:** nothing a caller needs. It is additive: placed in front of A,
  it changes only what is fed in as the code.

### Shape E: a short authentication string over a bare KEM
- **Form:** a KEM exchange first, then both people compare about 20 bits of
  the transcript (`records/findings.md:2883`).
- **Forbids:** being a PAKE. The refinement rules *"We need pake"*, a row in
  its own right and no fallback (`records/author-calls.md:627`). It is listed
  because FD-74 §4 pins it, and it is out.

## 5. The call

- **Chosen: Shape A.** It is the one candidate that does all of the following:
  - leaves ML-KEM exactly as FIPS 203 publishes it, so `K10` stays one
    standard module gated on standard vectors;
  - confines constant time to the steps the password touches, made constant
    time by their form, with fixed loops and no big integer, which a
    stall-class device at 4 KB can carry (PQPAKETEMPO:399-404, `:950-956`;
    `records/author-calls.md:628`);
  - adds no ideal cipher and no second machine against `:639`, since its
    oracles are labelled E206 calls;
  - fits about the pairing line at ML-KEM-768 in one round trip.

  B's vectors and interoperability serve a peer outside this tree, which the
  scope does not admit (`docs/decisions/decision-scope.md:10`). D stays open
  as an additive prefix if `:659` rules for a classical leg.

**FD-74 §6, item by item** (`records/findings.md:2889-2897`), then this row's
own questions:

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Item 1: what the KEM must prove | RESOLVED | Tempo takes NoIC's notions: OW-PCA and ANO-PCA at one checking query, and uniform keys (PQPAKETEMPO:650-653), held under seeds an adversary picks and resting on Oracle-MLWE (`:42`). ML-KEM satisfies NoIC's notions (PQPAKENOIC:433), and its split is exact, so the two key distributions are identical (PQPAKETEMPO:659, footnote 14). `K10` owes `Split` and `Keygen2` (`:644-649`): `t` is the encoded vector and `ρ` the key's last 32 bytes. Nothing is masked bytewise, so Kemeleon is not needed |
| 2 | Item 2: constant time on every step the password touches | RESOLVED by form for this row; the judgment DEFERRED(`K54`) | The password touches H1, H2, the Feistel's XOR and its group operation mod q, Htag and Hkey. H1 is SMD, with fixed loops and no big integer (PQPAKETEMPO:399-404). H2, Htag and Hkey are E206 calls. The seed is in clear, so ML-KEM's variable-time expansion leaks nothing about the password (`:950-952`). Under `records/author-calls.md:660`, `K54` lands last and checks these sites. Until then each is a named limit, the way `K54`'s cell names the Poly1305 tag check (`docs/arcs/crypto-primitives-arc.md:1205`) |
| 3 | Item 3: the online-guess bound and the cap on attempts | RESOLVED by the shape | One password test per session gives 2^-20 per attempt at twenty bits (PQPAKECAKE:539; PQPAKENGUYEN:75). The cap sits outside the PAKE (PQPAKECAKE:75), and the reach model asks who enforces it when the enforcer is the endpoint under attack (`.planning/REACH-MODEL.md:817-818`). The answer here is the type, not the endpoint. The code is linear, drawn through E215 on the device that shows it or read once from the person on the other, and one run consumes it whatever the outcome. So each code has exactly one attempt and no counter is trusted. This is requirement 4's *"a randomness source is linear so it cannot be reused"* (`docs/arcs/crypto-primitives-arc.md:136-137`) and `K55`'s single-use shape. The proof's loss, `qses · (qH,1 + qses + 1) · …` (PQPAKENOIC:923), is then bounded by the codes people start. The precedent for burning a code is unpinned (R1) |
| 4 | Item 4: the cost per attempt | RESOLVED, stated | The attacker pays one live session per guess, which the honest side sees fail. The honest side pays §4 A's cycles. Whether that fits a 4 KB stall-class target is unmeasured: the KEM's ~3.4 KB stack (`.planning/CRYPTO-TRANSLATION.md:431`) plus a held ~1.2 KB message exceeds 4 KB unless the messages stream (R4) |
| 5 | Item 5: sizes | RESOLVED as stated numbers; the set is A1 | At λ = 128: 1232 B and 1120 B at ML-KEM-768, 1616 B and 1600 B at ML-KEM-1024. If λ rises to 256 with the category, r is 96 B and the tag 64 B, giving 1664 B and 1632 B. Requirement 7's wire gate checks the set's figure against `.planning/REACH-MODEL.md:577` |
| 6 | Item 6: round trips | RESOLVED | One round trip after the code is entered. The tag confirms the responder to the initiator. The initiator is confirmed to the responder only implicitly: the caller writes the link secret or route key only after the first message sealed under it opens, a use of E214's key under the caller's label, outside the PAKE and leaving its key unchanged. No third flow. As a published pattern this is unpinned (R2) |
| 7 | Item 7: two callers from one primitive | RESOLVED | One primitive, one key per run. The caller's label goes into `fsid`, which feeds H1, H2, Htag and Hkey (PQPAKETEMPO:1002, `:1036-1044`), so a `d-link` run and a `d-route` run never agree on a key. That makes the label part of the proof, and no two-key theorem is needed (`records/findings.md:2885`). The draft's analogue is that parties match *"only if their PRS, public_context, and secret_context"* match (PQPAKEDRAFT:940). A ceremony that needs both keys runs two sessions, each spending its own code, and stops at the first failure. A guess against one code buys nothing against the other, so no session tests any code twice |
| 8 | Item 8: the ring for `K25` | DEFERRED(`K25`) | n = 256 and q = 3329 for every ML-KEM route (FIPS203:5032). SMD reduces mod the same q, so this row adds no second ring. The RLWE ring at n = 1024 is not taken |
| 9a | Item 9: which compiler | RESOLVED | Shape A |
| 9b | Item 9: a hybrid with CPace, or post-quantum alone | DEFERRED(`K11`) | Post-quantum alone now. The question is the registered `records/author-calls.md:659`, and the combiner is `K11`'s. Shape D is a prefix that leaves A unchanged, so this design does not wait on it |
| 9c | Item 9: does a one-time code need a post-quantum PAKE at all (PQPAKEDRAFT:248-257) | RESOLVED | The draft's point is that recovering a one-time code later is worth little. It also says the resulting channel's harvest-now-decrypt-later exposure remains (`:257`), which a classical exchange leaves open. Goal condition 4 is post-quantum (`docs/goals/own-web.md:46-47`), and the refinement rules a PAKE (`records/author-calls.md:627`) |
| 9d | Item 9: proofs that model only classical oracle access | **NEEDS-AUTHOR** | A2 below |
| 9e | Item 9: ML-KEM-768 or ML-KEM-1024, against the proof's loss and the attempt cap | **NEEDS-AUTHOR** | A1 below, the registered `records/author-calls.md:657`, cited and not answered here |
| 9f | Item 9: which Kemeleon revision and distance | RESOLVED | Shape A uses no Kemeleon. SMD's distance is 2^-180 (PQPAKETEMPO:409) |
| 9g | Item 9: ML-KEM or FrodoKEM | DEFERRED(`K7`) | FrodoKEM's power-of-two modulus makes the mask trivial (PQPAKETEMPO:163-164, `:224`), but Tempo's H1 already handles the prime modulus in constant time, and FIPS 203 is the standard pinned. The family is `K7`'s translation to settle |
| 9h | Item 9: the draft's parse slip | RESOLVED | Shape A does not implement OQUAKE |
| 10 | ML-KEM's own SHA3-256, SHA3-512 and SHAKE128 against E206's SHAKE256 alone | DEFERRED(`K10`) | `docs/arcs/parts/crypto-primitives-K4.md:317`; FIPS203:2220, `:2241`, `:2276`, `:2304`. Tempo's four oracles are this row's and run on E206 under separate labels, and the model needs only their independence |
| 11 | Party names in `fsid = (sid, A, B)` (PQPAKETEMPO:1002) | RESOLVED | Requirement 6 (`docs/arcs/crypto-primitives-arc.md:142`). A and B are the fixed role bytes for initiator and responder. `sid` is the caller's label. No name, principal or address enters. Distinct runs are kept apart by fresh ρ and by the code being single-use. Whether UC's requirement that `sid` be fixed before the run holds under that reading is a check for the audit and the translation's known-gaps slot |
| 12 | Randomness | RESOLVED | Through E215's cap at the declared position, which law 3 admits (`docs/arcs/parts/crypto-primitives-K18.md:288-290`). The initiator draws ML-KEM's `d` and `z`, 32 B each (FIPS203:2087-2089), and `r`, 3λ bits = 48 B, 112 B in all. The responder draws `m`, 32 B. The device that shows the code draws it too, at its length. That fills the "per the scheme" cell at `docs/arcs/parts/crypto-primitives-K18.md:260`. Everything else is derived, so with the draws fixed a transcript reproduces byte for byte |
| 13 | Position | RESOLVED, under `K33` | Per ceremony. §11 gives the PAKE "per pairing, per ceremony" (`.planning/REACH-MODEL.md:521`), and `K33`'s rule takes the more frequent member (`docs/arcs/parts/crypto-primitives-K33.md:233`). `K33`'s open calls (`records/author-calls.md:694-695`) concern a signed claim and a link open and do not reach this row |
| 14 | The output under requirement 8 | RESOLVED | Hkey's output is a root under E214's brand, the `link` or `route` root of `K35`'s forest (`docs/arcs/parts/crypto-primitives-K35.md:239-240`). Children descend by E216's edge at 24 rounds and capacity 512 (`records/author-calls.md:639`, `:670`). At λ = 128 the root carries 128 bits while the label's L is 256 (`docs/arcs/parts/crypto-primitives-K23.md:183`). Hkey's output length follows λ, so A1 sets it |
| 15 | The symmetric half after pairing | RESOLVED | Keyed work under the link or route key is the 12-round duplex (`records/author-calls.md:639`), with ChaCha20-Poly1305 kept beside it (`:80`). This row seals nothing |
| 16 | Requirement 1 | RESOLVED | The translation `docs/translations/pqpake-tempo.md` comes before the module. Its gather manifest is in §6 |

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1162-1167`):

- **Type indices:** the caller's label, `d-link` or `d-route`; E214's key
  term on the output; the code, linear. No peer index, per Q11.
- **Grades:** the code and everything derived from it are secret. The
  output's rung is "UC-PAKE, random oracle model, classical oracle access"
  until A2.
- **Witness:** a key, returned only after the tag verifies. A failure
  returns nothing and still spends the code.
- **Effects:** E215 draws at per ceremony, and two network flows.

**NEEDS-AUTHOR:**

- **A1. Which security category the KEM takes.** This is the registered
  `records/author-calls.md:657` (`unreviewed`), cited here and not answered.
  What this site adds is the following. Under Shape A at λ = 128, a pairing
  costs 2352 B at ML-KEM-768 and 3216 B at ML-KEM-1024, against the reach
  model's "~2.3 KB once" (`.planning/REACH-MODEL.md:577`). On a Cortex-M4 it
  takes 2.5, 3.2 and 1.9 million cycles against 3.6, 4.4 and 2.7 million
  (PQPAKETEMPO:1366-1370). The one IETF draft targets ML-KEM-1024
  (PQPAKEDRAFT:3036-3042). The row's recommended (b) would put pairing, which
  is paid once per relationship, at the top category. The answer sets λ, the
  wire numbers and Hkey's length, and the mint waits on it.
- **A2. Does a construction proven only against classical oracle access
  count as post-quantum for the canonical profile?** This is new and earns a
  row in [[records/author-calls]]. Every efficient post-quantum PAKE, Tempo
  included, is proven with an adversary that queries the random oracle
  classically. CHIC says so: *"our security proof does not allow the
  adversary to query the RO and IC in superposition"* (PQPAKECHIC:1421). NoIC
  names the obstacle (PQPAKENOIC:65, `:259`). The constructions with a
  quantum proof are *"less efficient"* and pinned only through NoIC
  (PQPAKENOIC:392-396). The canonical profile is the most hardened
  (`records/author-calls.md:605`). **Options:**
  - (a) Adopt Tempo, with the proof's model stated as the output's rung
    (requirement 9).
  - (b) Hold the PAKE until an efficient quantum-oracle proof exists.
  - (c) Take a construction proven against quantum adversaries, at a cost
    nobody has measured (R5).

  **Recommended: (a).** ML-KEM underneath is the post-quantum assumption. The
  gap is in the proof technique, every efficient candidate shares it, and the
  rung states it openly.

## 6. The mint packet

- **Elements:** one, after one translation that mints nothing. The parts
  constrain each other: the mask's key depends on `fsid` and the code, the tag
  and the key hash the same transcript, and the code's linearity is what bounds
  the proof's loss. So one element covers them. The KEM, the ring and the
  combiner are `K10`, `K25` and `K11`, roster rows still `open` and
  `unminted`.
- **The translation, first** (requirement 1): `docs/translations/pqpake-tempo.md`.
  Its gather manifest, in the tab-separated form of `.planning/sources/keccak-p.gather`:

  | slot | source | state | note |
  |---|---|---|---|
  | `construction` | `PQPAKETEMPO` | run | the protocol figure (`:994-1044`), Split and Keygen2 (`:644-649`), SMD (`:399-404`, `:422`), the oracles' ranges (`:1053-1054`) |
  | `compiler` | `PQPAKENOIC` | run | the compiler Tempo modifies, its KEM notions, its bound (`:923`) |
  | `kem` | `FIPS203` | run | sizes (`:5050-5052`), the ring (`:5032`), the randomness rule (`:2087-2096`) |
  | `vectors` | `-` | UNRUN | no Tempo vector is pinned; its code is cited at PQPAKETEMPO:451-452 with its licence unread (R3) |
  | `known-gaps` | `-` | UNRUN | the classical-oracle proof (A2), the `sid` reading (Q11), the unmeasured stack (R4) |

- **Band:** `UNASSIGNED`. The arc reserves none (`docs/arcs/crypto-primitives-arc.md:14`),
  so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The PAKE: a short code a person carried authenticates one post-quantum exchange, and an attacker gets one online guess per code.** Tempo's compiler over unmodified ML-KEM (K10): the initiator splits its key into t and ρ, masks t under a 2-round Feistel keyed by fsid, the code and ρ, and sends ρ in clear; the responder returns the encapsulation and a tag. H1 onto the key group by SMD in constant time; H2, Htag and Hkey are E206 calls under their own labels. fsid holds the caller's label, d-link or d-route, and two role bytes, never a name. The code is a linear one-time value one run consumes, success or failure. The output is an E214 root of K35's link or route tree, written by the caller only once the first message sealed under it opens. Draws through E215 at per ceremony. Proven UC in the ROM with classical oracle access. Waits on K10, K25, its translation, records/author-calls.md:657 and A2. | Not built | Tempo, Arriaga, Barbosa and Jarecki 2025 (PQPAKETEMPO:233); FIPS 203; records/findings.md FD-74 (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | pake | design | the PAKE: Tempo over ML-KEM, SMD at H1, labelled oracles over E206, the caller's label in fsid, a linear one-time code, an E214 root out, one round trip | K10, K25, E206, E207, E214, E215, E216, K33 | SH |`
- **The gate**, one phase. Each check names the mutant it must convict:
  1. **agreement:** equal codes give equal keys and a verifying tag; unequal
     codes give a failing tag and no key. Mutant: the code dropped from
     `fpkey`.
  2. **one attempt:** a code spent by a failed run, handed to a second run,
     fails to load. Mutant: the code's binder at ω.
  3. **caller label:** a `d-link` run against a `d-route` peer fails its tag,
     and the output's E214 type refuses use under the other label. Mutant:
     the label left out of `fsid`.
  4. **mask round trip:** unmasking the mask returns `t` on every sampled
     `(fpkey, t)`. Mutant: H2 keyed without `ρ`.
  5. **SMD:** every coefficient lies in `[0, q)`, and a census finds no branch
     or index on a secret, until `K54`. Mutant: H1 by rejection sampling.
  6. **KEM untouched:** the ML-KEM inside reproduces `K10`'s FIPS 203
     vectors. Mutant: SMD swapped into key generation.
  7. **wire:** each message has exactly the stated length for the set A1
     rules. Mutant: `r` at 2λ.
  8. **determinism:** with the draws fixed, a transcript and key reproduce
     byte for byte against the tree's own vectors (requirement 4). Mutant: a
     direct entropy read in place of E215's cap.
  9. **position:** the module declares per ceremony, and `K33`'s census
     refuses a hop root that reaches it. Mutant: the declaration at per hop.
- **Size:** an estimate, nothing measured. About 300 to 450 lines of module:
  the Feistel, SMD over 192-bit chunks reduced mod q, four labelled oracles,
  framing, and the code's carrier. About 300 lines of gate. The basis is the
  built kernels, `lib/crypto/chacha.chiral` at 163 lines and `poly1305.chiral`
  at 245, the latter with its own limb arithmetic. Files: one module under
  `lib/crypto/`, one gate script, one phase line in `tools/test/run-tests.sh`.
- **Waits on:** A1 and A2; `K7`'s translation and `K10`'s module, including
  `Split`; `K25`; E206, E207 (four oracle labels by `K23`'s extension rule),
  E214, E215 and E216 reaching built; `K33` for the census; `K54` for the
  constant-time judgment.
- **Research owed.** No row is opened, because this run writes one file:
  - **R1:** the precedent for burning a code after one failed attempt
    (`magic-wormhole`, from memory).
  - **R2:** a published pattern for confirming a key by its first use instead
    of by a third flow.
  - **R3:** the licence of Tempo's reference code (PQPAKETEMPO:451-452), and
    whether its outputs may serve as a differential under
    `docs/decisions/decision-inspiration-policy.md`.
  - **R4:** the resident and stack cost of Tempo over ML-KEM on a 4 KB target,
    with the messages streamed.
  - **R5:** the PAKEs proven against quantum adversaries that NoIC cites
    (PQPAKENOIC:392-396), unfetched, which A2's option (c) needs.
- **Related:** [[records/findings]] FD-74; `K7`, `K10`, `K11`, `K25`, `K33`,
  `K34`, `K43`, `K54`, `K55`; [[records/author-calls]] `:627`, `:657`, `:659`,
  `:660`.

Every `E#` named here is already minted. The unminted dependencies are named
as roster rows.
