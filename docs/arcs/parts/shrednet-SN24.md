---
row: shrednet/SN24
arc: shrednet
title: the pairing as a plain code exchange: two instances compare a short code carried out of band and record a link; the record holds the two-code scheme's fields, the rotating code's generator state and the sync code (`.planning/SHREDNET-WALKTHROUGH.md:54-64`), and the `insecure` form compares the code as plain bytes
kind: primitive
origin: new
req: 4, 5
status: draft
updated: 2026-11-22
---

# shrednet/SN24: the pairing as a plain code exchange

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** two instances that share no prior secret end with a pairing
  record each, naming the other's party, after one short code a person carried
  between them compared equal; the record holds the two-code scheme's state (the
  sync code that seeded it and the rotating code's generator), and every value
  of the exchange is indexed `insecure`, the code crossing the wire as plain
  bytes.
- **Serves:** requirement 4 of [[arcs/shrednet-arc]], "A party is reached by its
  identity through hops and by no global name" (the private path's step 2,
  `.planning/SHREDNET-WALKTHROUGH.md:41-52`, is how a party first becomes
  known without a public resolution), and requirement 5, "Insecure says so in
  its type, and the upgrade changes only the index": `shrednet/SN34` replaces
  the compare with the PAKE inside this module.
- **Goal:** [[goals/own-web]], condition 3.

## 2. What the tree holds

Measured 2026-11-22. **Bank:** no bank names pairing. [[banks/capability]],
[[banks/port]], [[banks/profile]] and [[banks/wire]] are the arc's banks
(bundle §7); none holds a pairing shard, and the arc's own census row reads
"party: no identity" (`docs/arcs/shrednet-arc.md`, §3 table, the `party`
group). The pairing is a sum of shards already designed in sibling elements,
measured below; it is one part of the `party` group, so it takes a section of
the shrednet record and no new bank. The position is [[banks/attack-position]]
Shard 11, swept for this row below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the scheme in prose: a rotating code from a generator both sides hold, a sync code that brings two generators into agreement, a person handling only short codes | `.planning/SHREDNET-WALKTHROUGH.md:54-59` | none, and *"The two-code scheme below is in no file"* (`:52`, `:105`) | nothing |
| the three constructions a human code can authenticate (SPAKE2, a short authentication string, a short secret over a PQ KEM); six spoken digits as about twenty bits | `.planning/REACH-MODEL.md:260-273` | DESIGNED | `shrednet/SN34` |
| which construction runs: PAKE, SAS, or both | `records/author-calls.md:666`, `unreviewed`; the PAKE ruled needed at `:627` | open | `shrednet/SN34` |
| the security index, `CryptoForm` with `insecure` alone | `E341`, `docs/elements/ledger.md:594`; `lib/protocol/shrednet/crypto-form.chiral` not yet written | DESIGNED | every shrednet part |
| the party: `(data Party ((l CryptoForm)) (party (pm (Mark l))))`, made by `party-of` over key bytes the party chooses, the digest FNV-1a-64 zero-padded to 24 B | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:201`, `:217-224` | DESIGNED (`E385`, ledger `:638`) | `E381`, `E402` |
| the joined routes keyed by a party's digest; `hop-table-read` refuses a second row for a party already joined (decision 15) | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:226-233`, `:170` | DESIGNED (`E381`, ledger `:634`) | `E403` |
| a width-guarded constant-form compare: `grant-same` answers false unless both operands are `grant-width`, then calls `tag-eq` | `docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:170-175` | DESIGNED (`E401`, ledger `:654`) | `E381` |
| `tag-eq`: `(-> Bytes Bytes Bool)`, `te-fold` folding `bor` of `bxor` over 16 index pairs and testing once; `pl-at` reads 0 past an operand's end | `lib/crypto/poly1305.chiral:232-239`, `:27-31` | ENFORCED (Phase 31) | `aead-open` |
| FNV-1a-64, the insecure hash | `lib/protocol/apc.chiral:126-130` | IMPLEMENTED | `E385` |
| the map with an insert that refuses a held key, and its lookup | `lib/prelude/map.chiral:113`, `:86` | IMPLEMENTED | `E381` |
| `i64->str` over every `I64` | `lib/prelude/prelude.chiral:87`; `E273` | ENFORCED (Phase 71) | many |
| the connection's `put` and `hear`, a parcel's payload fixed in length by the link's pair, no length field | `E357` (ledger `:610`); `docs/banks/attack-position.md:341` | DESIGNED | `E403` |
| an entropy crossing | none: `E215` unbuilt (`docs/elements/catalog.md:664`); no entropy crossing in the tree (`docs/banks/attack-position.md:520`) | none | |
| a trusted clock | none: the caller passes the instant until `clock/TI1` (`docs/banks/attack-position.md:580`) | none | |
| the pinned online-guess bound: one password test per session, success 1/\|D\| per attempt; the cap on attempts sits outside the PAKE | `records/findings.md:2891` (FD-74 §3: PQPAKECAKE:539, PQPAKENGUYEN:75, PQPAKECAKE:75) | pinned | |
| the pinned SAS figures: about 2^-ρ for a one-shot attack, ρ = 20 bits suggested; ZRTP's hash commitment limits the attacker to one guess at a 16-bit SAS | `records/findings.md:2883` (FD-74 §4: PQPAKESAS:99, :702; RFC6189:1138-1141) | pinned | |

**Prior art, and what is unpinned.** FD-74 pins SPAKE2-family PAKEs, the SAS
composition and ZRTP (`records/findings.md:2862-2891`). A grep of
`records/findings.md` for `numeric comparison`, `bluetooth`, `safety number`,
`passkey`, `TOTP`, `HOTP`, `6238` and `4226` returns no row, 2026-11-22. So
Bluetooth's numeric comparison, Signal's safety numbers, and the time step and
drift window of a rotating one-time code (RFC 6238) are **research owed**, and
no figure from them appears here. jala's rotating code plus passphrase is the
recovered precedent the walkthrough names (`.planning/SHREDNET-WALKTHROUGH.md:66-67`),
unpinned.

## 3. The delta

Every piece the exchange calls is designed or built: the party (`E385`), the
joined row and its refusal of a second (`E381`), the compare pattern (`E401`
over `tag-eq`), the hash, the map, the connection. Missing:

1. a **pairing record** holding the peer's party, the generator's seed and the
   last rotating step used, indexed;
2. the **offer** one instance holds while its code is carried, with an expiry,
   spent by its one compare;
3. the **claim** the other instance sends, the code and its key bytes, and the
   answer it accepts;
4. the **compare** of a code under a width guard over `tag-eq`;
5. the **generator**: a rotating code from the seed and a step, and its check
   that never accepts a step twice;
6. a **pairing table** keyed by the party's digest that refuses a second
   pairing for one party, as `E381` decision 15 refuses a second joined row.

**Verdict:** a real delta, one module.

## 4. The shapes

### Shape A: a carried code, one compare per offer
- **Form:** instance A makes an offer from a sync code and the instant; the
  person carries the code to B; B sends a claim (the code, then its key bytes)
  over the connection; A's `pairing-check` consumes the offer on every arm and
  answers a pairing when the widths hold, `tag-eq` agrees and the instant is
  before expiry. A answers with its key bytes; B's `pairing-accept` consumes its
  kept claim and records A. Both seed the generator from the sync code and the
  two party digests in a fixed order.
- **Costs:** one stranger's wrong guess spends the offer, so a stranger who can
  reach A can block a pairing (lockout, CWE 645); the person retries with a new
  code.
- **Forbids:** a second guess against one code, which gives the insecure form
  the PAKE's own bound of one test per session (FD-74 §3, PQPAKECAKE:539), so
  `SN34` changes the compare and the index and keeps the face.

### Shape B: a carried code with retries inside the window
- **Form:** as A, the offer kept across failed compares until expiry or a
  count.
- **Costs:** a guesser's odds grow with each attempt inside the window; the
  count is a second knob with no pinned value.
- **Forbids:** nothing A allows; it admits more guesses than the PAKE that
  replaces it, so the upgrade would change behaviour beyond the index.

### Shape C: a short string both instances display and the person compares
- **Form:** each instance shows a code derived from the exchanged bytes and the
  person confirms equality on both, ZRTP's form (FD-74 §4).
- **Costs:** in the `insecure` form nothing is exchanged that the code could
  authenticate: FNV-1a-64 cut to twenty bits is ground by any relay in about
  2^20 trials, so the string proves nothing a plain compare does not.
- **Forbids:** the carried flow, and it takes `records/author-calls.md:666`
  ahead of `SN34`, which owns it.

### Shape D: the record's fields reserved, no exchange until `SN34`
- **Costs:** nothing to build now. **Forbids:** every pairing before the PAKE,
  against the arc's insecure-first build (requirement 5 and `SN1`'s rule that
  each part ships its `insecure` form first).

## 5. The call

- **Chosen:** Shape A, because one compare per offer is the bound the upgrade
  keeps (FD-74 §3), so the `insecure` form and `SN34` share the face and
  requirement 5 holds; B admits more than the upgrade does, C settles an open
  call this row does not own, and D builds nothing.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | one compare per offer, or retries | RESOLVED: one | FD-74 §3 (`records/findings.md:2891`): one test per session, the cap outside the PAKE; the lockout cost is the precedent's own (PQPAKECAKE:75) |
| 2 | the code's width and alphabet | RESOLVED: six ASCII decimal digits, `pairing-code-width` 6, 10^6 values, about 2^-19.9 per guess | `.planning/REACH-MODEL.md:262-265` (six spoken digits, about twenty bits); FD-74 §4, PQPAKESAS:702 (ρ = 20 bits); a person types digits on any keypad |
| 3 | the compare | RESOLVED: `pairing-code-same`, false unless both operands are `pairing-code-width`, then `tag-eq`; equal widths at or below 16 read zeros past both ends, so the fold is exact | `E401`'s shape (SPEC `:170-175`); `lib/crypto/poly1305.chiral:27-31`, `:232-239`. A shared width-guarded helper would edit `E401`'s module and `tag-eq`'s home is `crypto-primitives/K58`'s (`E401` decision 11): not taken here |
| 4 | where the sync code comes from | RESOLVED, a limit: the caller passes it, as `E401`'s endpoint chooses grant bytes | no entropy crossing (`E215` unbuilt); `SN34` draws it through `K18` (`E215`) |
| 5 | the instant and the offer's lifetime | RESOLVED in form: the caller passes the instant as an `I64` second; `pairing-offer-window` and `pairing-step` are module defs. Their values are research owed before the SPEC's step 0 (RFC 6238's time step and drift, pinned) | `clock/TI1` for trust in the instant (`docs/banks/attack-position.md:580`); the value overrides follow `SN7`'s rule that a profile's override of a canonical value is the connection's |
| 6 | the generator | RESOLVED: seed = sync code, then the lesser party digest, then the greater, under `mark-digest-cmp`; the code at step t is FNV-1a-64 of seed and t's eight bytes, modulo 10^6, as six digits zero-padded; the record keeps the last step accepted and refuses any step at or below it | the walkthrough's two layers (`.planning/SHREDNET-WALKTHROUGH.md:58-59`); `E385`'s hash and order; the step floor closes replay of a rotating code. `SN34` replaces the hash with a keyed one, inside the module |
| 7 | the claim's wire form | RESOLVED: the code at its width, then the key bytes to the payload's end; no length field. A key of zero bytes, or a payload shorter than the code, is refused | the payload's length is the link's (`docs/banks/attack-position.md:341`), so no length can disagree with the data |
| 8 | a second pairing for a party already paired | RESOLVED: refused by `m-insert-new` at the party's digest, the table unchanged | `E381` decision 15 (SPEC `:233`); re-pairing after revocation is `shrednet/SN26`'s |
| 9 | the joined row a pairing implies | RESOLVED: the module returns the `Party`; the subject hands `(Pair party route)` to `E381`'s `hop-table-read`. The module imports no hop table | `E381` SPEC `:226-233`; keeps this module a leaf over `E341`, `E385`, the map and `tag-eq` |
| 10 | which construction `SN34` runs | DEFERRED(`shrednet/SN34`) | `records/author-calls.md:666`, `unreviewed`, already registered. **Recommendation for the author:** rule PAKE or both. A SAS-only ruling changes this face (the person compares instead of carrying), so `SN34` would edit callers, an exception to requirement 5 that its design would have to name |
| 11 | revocation of a pairing | DEFERRED(`shrednet/SN26`) | the endpoint ceasing to honour, a revoked list (`docs/arcs/shrednet-arc.md` row SN26) |

No NEEDS-AUTHOR raised by this row. Question 10 is an existing row, owned by
`SN34`, carried here as a recommendation.

## The position: Shard 11, a short code a person carries, compared once against a stranger's claim

Swept in session by this design, 2026-11-22, and appended to
[[banks/attack-position]] as "Shard 11, continued: a short code a person
carries out of band" at the bank's end. CWE lines are into the pinned research
view `CVCWECSV`. The state column is today's: nothing is built, so every row
is how the shape holds it.

| class | CWE (`CVCWECSV`) | held by |
|---|---|---|
| brute force inside the window | 307 (`:267`), 799 (`:651`) | construction: one compare per offer, the offer linear and spent on every arm, so one guess at 10^-6 per code the person carries (decision 1, 2); gate: a second claim against one offer cannot be written (the offer is consumed), and a run mutant keeping the offer on mismatch reds |
| a stranger's wrong guess spending the offer, so a pairing is blocked | 645 (`:550`) | limit, the price of one guess (PQPAKECAKE:75): the person sees the refusal and carries a new code |
| the code read off the wire, then used first | 319 (`:278`), 294 (`:254`) | limit, said in the type (`pairing-crypto-form` is `insecure`; the `insecure` frame's seal slots are zero, `shrednet/SN10`); `shrednet/SN30` seals, `shrednet/SN34` sends no code at all |
| a relay between the two instances swapping its own key bytes under the carried code | 300 (`:260`), 290 (`:251`) | limit in the `insecure` form: the code binds nothing about the exchange, so A records the relay's party; the person sees which party digest was paired, a check outside the type. Closed by `SN34`, where the code authenticates the exchange (FD-74 §2, §4) |
| shoulder-surfing: the code read by a bystander and claimed first | 549 (`:467`) | construction: the legitimate claim then fails visibly (the offer spent), so a surfed code cannot pass silently; limit: the race itself, narrowed by the window (decision 5) |
| a code predictable to a guesser | 330 (`:288`) | limit: the caller chooses the sync code, as `E401`'s grant; `SN34` draws it through `E215` |
| compare time revealing the matching prefix | 208 (`:182`) | construction in source: `pairing-code-same` calls `tag-eq`, which folds all 16 pairs and tests once; gate: a census that it names `tag-eq` and the module holds no `bget` in a compare, against an early-exit mutant; below source `crypto-primitives/K54`'s |
| a short or long operand matching on a zero tail or a prefix | 1023 (`:709`) | construction: the width guard on both operands (decision 3); gate: widths 0, 5, 7, 17 answer false, against a mutant dropping the guard |
| a code accepted after its window | 613 (`:525`), 324 (`:282`) | construction: `pairing-check` compares the instant against the offer's expiry before the codes; limit until `clock/TI1`: the caller passes the instant |
| a rotating code replayed | 294 (`:254`) | construction: the record's step floor refuses any step at or below the last accepted (decision 6) |
| the generator's seed captured, so every later code is known | 316 (`:275`), 330 (`:288`) | limit, said in the type: the seed is the plain sync code and FNV-1a-64 is unkeyed; residency is `E336`'s (Shard 9); `SN34` keys the generator |
| a second pairing replacing a party's first | 639 (`:544`) | construction: the table refuses a held digest (decision 8) |
| the paired party taken as proved identity | 287 (`:248`), 1390 (`:929`) | limit, said in the type: `party-of` hashes bytes the claimant chose (`E385`), so a pairing proves that whoever held the code chose those bytes; `SN33` binds the seal to a key |
| the code or seed written to a log | 532 (`:454`) | construction: no printer arm; one exit for the code to show (`pairing-offer-code`), counted by a site census |

Three classes appear in [[bug-classes]] under no row, measured by a grep of
`docs/definitions/bug-classes.md` for `shoulder`, `relay`, `lockout` and
`man-in-the-middle`, 2026-11-22: the human channel observed, a relay between
two endpoints, and a lockout a stranger triggers. Named for the register.

## 6. The mint packet

- **Elements:** one. The record, the offer, the claim, the compare and the
  generator constrain each other: the generator is seeded at the compare's
  success from the offer's code and both parties, and the record's step floor
  is the generator's.
- **Band:** `UNASSIGNED`. The arc holds no band (`docs/arcs/shrednet-arc.md:16`).
- **Depends on:** `E341` (the kind), `E342` (the name check), `E385` (`Party`,
  `party-of`, `mark-digest-cmp`), `tag-eq` (built). Composes with `E381` and
  `E357` in the subject only.
- **Catalog row:**
  `| E<NN> | **The pairing as a plain code exchange: one short code a person carries, compared once, records each instance's party at the other.** lib/protocol/shrednet/pairing.chiral, CryptoForm first per E341: pairing-crypto-form, the part's constant, insecure; pairing-code-width 6 (six ASCII digits), pairing-offer-window and pairing-step as defs whose values the SPEC pins from research; PairingOffer, linear, holding the sync code and its expiry; PairingClaim, linear, the code a person typed; Pairing, the record: the peer's Party, the generator's seed (the sync code, then the two party digests in mark-digest-cmp order) and the last step accepted; pairing-offer, pairing-offer-code (the one exit of the code to show), pairing-claim and its payload (the code, then the key bytes to the payload's end, no length field), pairing-check consuming the offer on every arm (paired, mismatch, expired, short), pairing-accept consuming the claim against the answer's key bytes, pairing-code-same (a width guard, then tag-eq), pairing-code-at (FNV-1a-64 of the seed and the step, modulo 10^6, six digits), pairing-rotating-check refusing a step at or below the floor, and PairingTable over E27's map at the party's digest, refusing a second pairing for one party as E381 decision 15 does. No printed form. The PAKE and keyed generator are shrednet/SN34's, revocation shrednet/SN26's | primitive | SPAKE2, ZRTP's SAS, a rotating one-time code | external standard | the private path's step 2 (.planning/SHREDNET-WALKTHROUGH.md:41-67) in its insecure form, one guess per offer as the PAKE allows (records/findings.md FD-74 §3) | SH |`
- **Ledger row,** appended after the ledger's last row:
  `| E<NN> | pairing | design | the pairing: PairingOffer, PairingClaim, Pairing, PairingTable, pairing-crypto-form, pairing-code-width, pairing-offer-window, pairing-step, pairing-offer, pairing-offer-code, pairing-claim, pairing-check, pairing-accept, pairing-code-same over tag-eq, pairing-code-at, pairing-rotating-check, pairing-table-add, pairing-table-get in lib/protocol/shrednet/pairing.chiral; the judge prog/gate-pairing.chiral and front end tools/test/pairing.sh; rows for a matching code paired both ways, a mismatch, an expired offer, widths 0, 5, 7 and 17, a zero-byte key, a second pairing refused, a rotating code at the floor refused and above it accepted, the census that pairing-code-same names tag-eq, the pairing-offer-code site census; run mutants for the offer kept on mismatch, the width guard dropped, an early-exit compare, the expiry test dropped and the step floor dropped | shrednet/SN24, E341, E342, E385, E381, E357, shrednet/SN26, shrednet/SN34, crypto-primitives/K54, crypto-primitives/K58, clock/TI1 | SH |`
- **Size:** seven files, about 520 lines: `pairing.chiral` about 130, the judge
  about 220, the front end about 100, a subject about 50, a residue file about
  15, one `MAP.md` row and one `run_phase` line. Basis: `E401`'s seven files at
  about 350 lines over six defs (`docs/arcs/parts/shrednet-SN25.md` §6), here
  about sixteen defs with three linear values.
- **Research owed before the SPEC** (non-blocking for the mint): RFC 6238's time
  step and drift window, and NIST SP 800-63B's lifetime for an out-of-band
  code, pinned, to set `pairing-offer-window` and `pairing-step`; Bluetooth's
  numeric comparison and Signal's safety numbers, pinned, only if `SN34`'s
  design cites them.
- **Probes the SPEC owes** (none run here; `contain.sh` is on hold):
  - **P1** the module loads over `crypto-form`, `mark`, the map and
    `crypto/poly1305`, and passes `E342`'s name check; `pairing-` components
    collide with no reserved word, and `Pair` (prelude) is no component of any
    name here.
  - **P2** binding a `PairingOffer` twice is refused (`E242`), so a second
    compare against one offer cannot be written.
  - **P3** `tag-eq` of two equal 6 B codes answers true, and of a 6 B code
    against the same code plus a zero byte answers true, the case the guard
    exists for; `pairing-code-same` answers false on the second.
  - **P4** `pairing-code-at` at steps 0, 1 and 2^40 prints six digits each,
    zero-padded, under `i64->str`.
- **Related:** [[arcs/shrednet-arc]], [[arcs/parts/shrednet-SN25]],
  [[arcs/parts/shrednet-SN16]], [[arcs/parts/shrednet-SN1]],
  [[banks/attack-position]], [[banks/wire]].
