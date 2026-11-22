---
row: shrednet/SN24
arc: shrednet
title: the pairing as a plain code exchange: two instances compare a short code carried out of band and record a link; the record holds the two-code scheme's fields, the rotating code's generator state and the sync code (`.planning/SHREDNET-WALKTHROUGH.md:54-64`), and the `insecure` form compares the code as plain bytes
kind: primitive
origin: new
req: 4, 5
status: audited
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
[[banks/port]], [[banks/profile]] and [[banks/wire]] are the arc's banks; none holds a pairing shard, and the arc's own census row reads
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
| the party: `(data Party ((l CryptoForm)) (party (pm (Mark l))))`, made by `party-of` over key bytes the party chooses, the digest FNV-1a-64 zero-padded to 24 B | `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:201`, `:213-225`; the order `mark-digest-cmp` at `:610` | DESIGNED (`E385`, ledger `:638`) | `E381`, `E402` |
| the joined routes keyed by a party's digest; `hop-table-read` refuses a second row for a party already joined (decision 15) | `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:226-233`, `:170` | DESIGNED (`E381`, ledger `:634`) | `E403` |
| a width-guarded constant-form compare: `grant-same` answers false unless both operands are `grant-width`, then calls `tag-eq` | `docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:170-175` | DESIGNED (`E401`, ledger `:654`) | `E381` |
| `tag-eq`: `(-> Bytes Bytes Bool)`, `te-fold` folding `bor` of `bxor` over 16 index pairs and testing once; `pl-at` reads 0 past an operand's end | `lib/crypto/poly1305.chiral:232-239`, `:27-31` | ENFORCED (Phase 31) | `aead-open` |
| where `tag-eq` lives: `K58`'s part A3 holds it open, moved into `K55`'s record module or imported by it | `docs/arcs/parts/crypto-primitives-K58.md:452-454`; `E401` decision 11 (`docs/arcs/parts/shrednet-SN25.md:207`) | open | `crypto-primitives/K58`, `K54` |
| importing `crypto/poly1305` charges no crossing and carries its and ChaCha20's 456 lines into the importing blob | `docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:59` | DESIGNED (`E401`) | `E401` |
| a payload is `n` bytes at one of three rows, so a content length inside it is the verb's to carry | `docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:73`; `docs/banks/attack-position.md:341` | DESIGNED (`E391`, `E351`) | `E391` |
| FNV-1a-64, the insecure hash | `lib/protocol/apc.chiral:126-130` | IMPLEMENTED | `E385` |
| the map with an insert that refuses a held key, and its lookup | `lib/prelude/map.chiral:113`, `:86` | IMPLEMENTED | `E381` |
| `i64->str` over every `I64` | `lib/prelude/prelude.chiral:87`; `E273` | ENFORCED (Phase 71) | many |
| the connection's `put` and `hear`, a parcel's payload fixed in length by the link's pair, no length field | `E357` (ledger `:610`); `docs/banks/attack-position.md:341` | DESIGNED | `E403` |
| an entropy crossing | none: `E215` unbuilt (`docs/elements/catalog.md:664`); no entropy crossing in the tree (`docs/banks/attack-position.md:521`) | none | |
| a trusted clock | none: the caller passes the instant until `clock/TI1` (`docs/banks/attack-position.md:581`) | none | |
| the pinned online-guess bound: one password test per session, success 1/\|D\| per attempt; the cap on attempts sits outside the PAKE | `records/findings.md:2891` (FD-74 §3: PQPAKECAKE:539, PQPAKENGUYEN:75, PQPAKECAKE:75) | pinned | |
| the pinned SAS figures: about 2^-ρ for a one-shot attack, ρ = 20 bits suggested; ZRTP's hash commitment limits the attacker to one guess at a 16-bit SAS | `records/findings.md:2883` (FD-74 §4: PQPAKESAS:99, :702; RFC6189:1138-1141) | pinned | |
| the pinned short-code figures: six digits the floor; failed attempts capped across sessions and across fresh codes, at most 100 consecutive (10^-4 against six digits), lower admitted; a success clears the count, a disabled authenticator rebinds; a 30 s step and at most one step of delay; a carried code valid at most 600 s; a binding code of 40 bits | `records/findings.md:6907` (FD-246: RFC4226:552-553, :541-543; SP80063B4:1101, :1350, :1353, :1370; RFC6238:318, :305-306; SP80063B4:1099, :1819, :1813) | pinned | |

**Prior art, and what is unpinned.** FD-74 pins SPAKE2-family PAKEs, the SAS
composition and ZRTP (`records/findings.md:2862-2891`). A grep of
`records/findings.md` for `numeric comparison`, `bluetooth`, `safety number`,
`passkey`, `TOTP`, `HOTP`, `6238` and `4226` returned no row before FD-246.
RFC 6238, RFC 4226 and NIST SP 800-63B-4 are FD-246 (`records/findings.md:6907`),
which sets decisions 5 and 13 and the counts of decisions 1 and 6. Bluetooth's
numeric comparison and Signal's safety numbers are **research owed**, only if
`SN34`'s design cites them. ⚑ *Said until 2026-11-22: the time step and drift
window of a rotating one-time code (RFC 6238) research owed, no figure from it
here.* jala's rotating code plus passphrase is the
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
   pairing for one party, as `E381` decision 15 refuses a second joined row;
7. a **failure count** across offers and across rotating steps, which a fresh
   code does not reset, locking at a cap (FD-246).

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
  code. The stranger's odds are capped: a count of consecutive failed checks
  runs across offers and a fresh code does not reset it (SP80063B4:1101), so a
  run of failures wins with probability at most c·10^-6 at a cap of c, 10^-5
  at the canonical 10 (decision 13), and then new offers stop until the person
  resets the count. ⚑ *Said until 2026-11-22: over n offers at most n·10^-6, n
  counted by the person, with no count across offers; FD-246 item 5(b)
  measured that against NIST's rule that a fresh code does not reset the
  count.* The denial is not bounded in time: while the stranger can reach A
  inside a window it spends every offer it reaches first, and at the cap it
  locks new offers until the person resets; the `PAKE` of `SN34` keeps that
  price (PQPAKECAKE:75).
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
| 1 | one compare per offer, or retries; a count across offers | RESOLVED: one compare per offer, and a count of consecutive failed checks across offers that a fresh code does not reset. The count lives in a linear `PairingGuard`: `pairing-offer` consumes it and the offer holds it while the code is carried, so one offer is out per guard and no older count can be kept back; `pairing-check` answers the guard on every arm, raised by one on a mismatch or an unread claim, kept on an expired offer or A's own unfit key, cleared on a pairing; at `pairing-fail-cap` (decision 13) `pairing-offer` answers `pairing-locked` with the guard, and `pairing-guard-reset`, the person's act at the instance, clears it ⚑ *Said until 2026-11-22: RESOLVED: one, with no count across offers.* | FD-74 §3 (`records/findings.md:2891`): one test per session, the cap outside the PAKE; the lockout cost is the precedent's own (PQPAKECAKE:75). FD-246 (`records/findings.md:6907`): the count spans fresh codes (SP80063B4:1101) and sessions (RFC4226:552-553), a success clears it (SP80063B4:1370), a disabled authenticator rebinds (SP80063B4:1350). The count is behaviour, not a cipher, so it lands in the `insecure` form now: the cap sits outside the PAKE (FD-74 §3), so `SN34` brings none, and a guard and a locked arm added at `SN34` would edit every caller, against requirement 5's zero edits outside the producing module; nor does the index say it, since `insecure` marks the plain code and the unkeyed hash, not a missing count |
| 2 | the code's width and alphabet | RESOLVED: six ASCII decimal digits, `pairing-code-width` 6, 10^6 values, so one guess succeeds with 10^-6 = 2^-(6·log2 10) = 2^-19.93, FD-74 §3's 2^-20 for twenty bits less 0.07 bit | `.planning/REACH-MODEL.md:262-265` (six spoken digits, about twenty bits); FD-74 §4, PQPAKESAS:702 (ρ = 20 bits); a person types digits on any keypad |
| 3 | the compare | RESOLVED: `pairing-code-same`, false unless both operands are `pairing-code-width`, then `tag-eq`; equal widths at or below 16 read zeros past both ends, so the fold is exact | `E401`'s shape (SPEC `:170-175`); `lib/crypto/poly1305.chiral:27-31`, `:232-239`. A shared width-guarded helper would edit `E401`'s module, and `tag-eq`'s home is `crypto-primitives/K58`'s open part A3 (`docs/arcs/parts/crypto-primitives-K58.md:452-454`) with `K54` owning the compare sites, so neither is taken here. The module imports `crypto/poly1305` as `E401` does, charging no crossing and carrying 456 lines (`E401` SPEC `:59`) until `SN30` brings the module in for the seal; the import line follows `tag-eq` wherever A3 puts it, as `E401`'s does |
| 4 | where the sync code comes from | RESOLVED, a limit: the caller passes it, as `E401`'s endpoint chooses grant bytes | no entropy crossing (`E215` unbuilt); `SN34` draws it through `K18` (`E215`) |
| 5 | the instant and the offer's lifetime | RESOLVED in form: the caller passes the instant as an `I64` second; `pairing-offer-window` and `pairing-step` are module defs, `pairing-step` 30 (RFC6238:318) and `pairing-offer-window` 600 (SP80063B4:1099, :1819), from FD-246 ⚑ *Said until 2026-11-22: their values research owed before the SPEC's step 0.* | `clock/TI1` for trust in the instant (`docs/banks/attack-position.md:581`); the value overrides follow `SN7`'s rule that a profile's override of a canonical value is the connection's |
| 6 | the generator | RESOLVED: seed = sync code, then the lesser party digest, then the greater, under `mark-digest-cmp`; the code at step t is FNV-1a-64 of seed and t's eight bytes, its sign bit cleared (`band` with 2^63 − 1), modulo 10^6, as six digits zero-padded: `fnv1a` answers a two's-complement `I64` (`lib/protocol/apc.chiral:124-130`), so a remainder of the raw hash is negative for half the steps; the record keeps a step floor, and every check at a step at or above the floor raises it past that step on every arm, matched or not, so each step admits one compare (decision 1's bound carried to the rotating code) and a step at or below the floor is refused. The record also counts consecutive wrong codes: a wrong code raises the count, a right one clears it, and at `pairing-fail-cap` (decision 13) the check answers `pairing-step-locked` before any compare, the table unchanged, until `shrednet/SN26`'s re-pairing. A stale or locked check answers no table, so neither counts and the count rises at most once a step. The check compares the current step alone ⚑ *Said until 2026-11-22: no count across steps; FD-246 item 5(c) measured 2880 guesses a day at a 30 s step, about 65% over a year.* | the walkthrough's two layers (`.planning/SHREDNET-WALKTHROUGH.md:58-59`); `E385`'s hash and order; the step floor closes replay of a rotating code, and raising it on a mismatch closes guessing within a step, at the price of a stranger spending that step, as it spends an offer. The count carries decision 1's across steps (FD-246: SP80063B4:1350, :1370; RFC4226:552-553); a locked pairing rebinds, NIST's rule for a disabled authenticator, and rebinding a held party is `SN26`'s (decision 8). No delay step: RFC6238:305-306 recommends at most one, a ceiling, and a step of delay would compare two codes per claim, doubling `s` in RFC4226:443, so zero is the canonical most hardened (`records/author-calls.md:605`); a profile wanting one is a new row, since it changes the check's compares, not a value. `SN34` replaces the hash with a keyed one, inside the module |
| 7 | the claim's wire form | RESOLVED: the code at its width, then a key length in a field whose width the SPEC fixes from `E391`'s payload reads, then the key, then zeros to the payload's end. Refused: a length of zero, a length running past the payload's `n`, a nonzero byte after the key | a payload is `n` bytes at its row (`E391` SPEC `:73`), so key bytes read to the payload's end would take its zero padding as key; Shard 4's row hands a content length inside the payload to the verbs, tested against `n` before the read (`docs/banks/attack-position.md:341`) |
| 8 | a second pairing for a party already paired | RESOLVED: refused by `m-insert-new` at the party's digest, the table unchanged | `E381` decision 15 (SPEC `:233`); re-pairing after revocation is `shrednet/SN26`'s |
| 9 | the joined row a pairing implies | RESOLVED: the module returns the `Party`; the subject hands `(Pair party route)` to `E381`'s `hop-table-read`. The module imports no hop table | `E381` SPEC `:226-233`; keeps this module a leaf over `E341`, `E385`, the map and `tag-eq` |
| 10 | which construction `SN34` runs | DEFERRED(`shrednet/SN34`) | `records/author-calls.md:666`, `unreviewed`, already registered. **For the author:** option (a), the PAKE alone, keeps this face, so `SN34` changes the compare and the index alone. Options (b) and (c), the row's recommendation, each add a string the person compares and confirms, an input this face lacks, so `SN34` would edit callers, an exception to requirement 5 that its design would have to name; (b) also drops the carried code |
| 11 | revocation of a pairing | DEFERRED(`shrednet/SN26`) | the endpoint ceasing to honour, a revoked list (`docs/arcs/shrednet-arc.md` row SN26) |
| 12 | the index on the module's own types | RESOLVED: `PairingGuard`, `PairingOffer`, `PairingClaim`, `Pairing` and `PairingTable` each take `CryptoForm` first and are made at `pairing-crypto-form`, so every limit below marked "said in the type" is read off each value's type, and requirement 5's fixture applies to each | `E341`'s rule, every data under the directory `CryptoForm`-first (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-40`); `E385`'s `Party` (SPEC `:201`), `E401`'s `Grant` (SPEC `:170-175`) |
| 13 | the cap's value | RESOLVED: `pairing-fail-cap` 10, one def for both counts, the canonical value; a profile overrides it under decision 5's rule, up to NIST's 100 | RFC4226:541-543: the cap set as low as possible while usability holds; NIST's 100 is an upper bound that admits lower (SP80063B4:1353). No pinned source gives a figure below 100, so 10 is this design's, the canonical configuration being the most hardened (`records/author-calls.md:605`, `:612`): 10·10^-6 = 10^-5 before a lock, against 10^-4 at 100. A stranger reaches the lock at any cap, spending c offers or c steps, so the value moves the odds and how often a person's own slips lock, nothing else |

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
| brute force across offers, a fresh code per guess | 307 (`:267`), 799 (`:651`) | construction: the guard's count of consecutive failed checks spans offers, a fresh code not resetting it, and locks new offers at `pairing-fail-cap`, so a run of failures wins with probability at most 10^-5 at the canonical 10 (decisions 1, 13; FD-246, SP80063B4:1101); gate: run mutants dropping the offer cap, leaving a mismatch or an unread claim uncounted, and keeping the count on a pairing each red |
| a stranger's wrong guess spending the offer, so a pairing is blocked | 645 (`:550`) | limit, the price of one guess (PQPAKECAKE:75): the person sees the refusal and carries a new code. Bounded in odds, not in time: a run of failures wins with probability at most c·10^-6 at the cap c (decision 13); at the cap new offers lock until the person resets the guard, a lock the person sees; the denial lasts while the stranger reaches A inside a window, and `SN34`'s PAKE keeps it ⚑ *Said until 2026-11-22: over n offers at most n·10^-6 (FD-74 §3), n set by the person.* |
| the code read off the wire, then used first | 319 (`:278`), 294 (`:254`) | limit, said in the type: the claim is `(PairingClaim pairing-crypto-form)` (decision 12) inside a frame whose seal slots are zero in the `insecure` form (`shrednet/SN10`); `shrednet/SN30` seals, `shrednet/SN34` sends no code at all |
| a relay between the two instances swapping its own key bytes under the carried code | 300 (`:260`), 290 (`:251`) | limit, said in the type: the code binds nothing about the exchange, so A records the relay's party, and the record is `(Pairing pairing-crypto-form)` holding a `(Party party-crypto-form)` (decision 12); beyond the type, the person can read which party digest was paired. Closed by `SN34`, where the code authenticates the exchange (FD-74 §2, §4) |
| shoulder-surfing: the code read by a bystander and claimed first | 549 (`:467`) | construction: the legitimate claim then fails visibly (the offer spent), so a surfed code cannot pass silently; limit: the race itself, narrowed by the window (decision 5) |
| a code predictable to a guesser | 330 (`:288`) | limit: the caller chooses the sync code, as `E401`'s grant; `SN34` draws it through `E215` |
| compare time revealing the matching prefix | 208 (`:182`) | construction in source: `pairing-code-same` calls `tag-eq`, which folds all 16 pairs and tests once; gate: a census that it names `tag-eq` and the module holds no `bget` in a compare, against an early-exit mutant; below source `crypto-primitives/K54`'s |
| a short or long operand matching on a zero tail or a prefix | 1023 (`:709`) | construction: the width guard on both operands (decision 3); gate: widths 0, 5, 7, 17 answer false, against a mutant dropping the guard |
| a key length running past the payload, or the payload's zero padding read as key | 130 (`:113`), 125 (`:108`) | construction: the claim's key length is tested against the payload's `n` before the key is read, zero refused, every byte after the key tested zero (decision 7); gate: rows for a length past `n`, a zero length and a nonzero tail |
| a code accepted after its window | 613 (`:525`), 324 (`:282`) | construction: `pairing-check` compares the instant against the offer's expiry before the codes; limit until `clock/TI1`: the caller passes the instant |
| a rotating code replayed | 294 (`:254`) | construction: the record's step floor refuses any step at or below the last accepted (decision 6) |
| brute force against the rotating code within one step | 307 (`:267`) | construction: the floor rises past a step on every check at it, matched or not, so one guess per step at 10^-6 (decision 6); gate: a run mutant leaving the floor on a mismatch reds. The price: a stranger's wrong guess spends that step for the holder, as for the offer |
| brute force against the rotating code across steps | 307 (`:267`) | construction: the record counts consecutive wrong codes and locks the pairing at `pairing-fail-cap`, a right code clearing it, so a run wins with probability at most 10^-5 at the canonical 10, where FD-246 item 5(c) measured 2880 guesses a day uncapped (decisions 6, 13); gate: run mutants dropping the rotating cap, leaving a wrong code uncounted, and keeping the count on a right code each red |
| a stranger locking a pairing with wrong rotating codes | 645 (`:550`) | limit: c wrong codes over c steps, five minutes at 10 and 30 s, lock the pairing until `shrednet/SN26`'s re-pairing, NIST's rebind of a disabled authenticator (SP80063B4:1350); waits rising toward the cap (SP80063B4:1363) are a MAY, unbuilt. The stranger must hold the party's digest and reach the instance |
| a count refunded by a copied, forged or second guard or table | 307 (`:267`), 837 (`:673`) | limit: the counts hold for whoever threads the latest guard and table. The guard is linear, so an older one cannot be kept back and two offers cannot share one; a module naming its constructor can still forge one (GAP-28, `docs/definitions/status-ledger.md:210`), `pairing-guard-new` makes a second, and the table is unrestricted (`E404` SPEC §5's older-table limit) |
| six digits as the binding of two parties | 334 (`:292`) | limit: 19.93 bits (decision 2), below NIST's 40-bit binding code for adding an authenticator across endpoints (SP80063B4:1813, FD-246 item 5(e)); six digits meet NIST's short-range pairing code (§3.2.11), which NIST pairs with a channel the devices already share. How pairing by a human secret runs, and so what code it binds, is `records/author-calls.md:666`, `unreviewed`, `SN34`'s; this design takes none of its options |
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
  `| E<NN> | **The pairing as a plain code exchange: one short code a person carries, compared once, records each instance's party at the other.** lib/protocol/shrednet/pairing.chiral, CryptoForm first per E341: pairing-crypto-form, the part's constant, insecure; pairing-code-width 6 (six ASCII digits), pairing-offer-window 600 and pairing-step 30 from FD-246, pairing-fail-cap 10; PairingGuard, PairingOffer, PairingClaim, Pairing and PairingTable each CryptoForm-first at pairing-crypto-form; PairingGuard, linear, the count of consecutive failed checks across offers, which a fresh code does not reset; PairingOffer, linear by the guard it holds while the code is carried, with the sync code and its expiry; PairingClaim, linear, the code a person typed; Pairing, the record: the peer's Party, the generator's seed (the sync code, then the two party digests in mark-digest-cmp order), the last step accepted and a count of consecutive wrong rotating codes; pairing-guard-new, pairing-guard-bump, pairing-guard-reset, pairing-offer consuming the guard and locked at pairing-fail-cap, pairing-offer-code (the one exit of the code to show), pairing-claim and its payload (the code, a key length tested against the payload's n, the key, zeros to the end), pairing-check consuming the offer on every arm (paired, mismatch, expired, short, key refused), each answering the guard, raised on a mismatch or an unread claim and cleared on a pairing, pairing-accept consuming the claim against the answer's key bytes, pairing-code-same (a width guard, then tag-eq), pairing-code-at (FNV-1a-64 of the seed and the step, sign bit cleared, modulo 10^6, six digits), pairing-rotating-check refusing a step at or below the floor, raising the floor past every step it checks, counting wrong codes and locking the pairing at pairing-fail-cap until re-pairing, and PairingTable over E27's map at the party's digest, refusing a second pairing for one party as E381 decision 15 does. No printed form. The PAKE and keyed generator are shrednet/SN34's, revocation shrednet/SN26's | primitive | SPAKE2, ZRTP's SAS, a rotating one-time code | external standard | the private path's step 2 (.planning/SHREDNET-WALKTHROUGH.md:41-67) in its insecure form, one guess per offer as the PAKE allows (records/findings.md FD-74 §3), and failures capped across offers and steps (FD-246) | SH |`
- **Ledger row,** appended after the ledger's last row:
  `| E<NN> | pairing | design | the pairing: PairingGuard, PairingOffer, PairingClaim, Pairing, PairingTable, pairing-crypto-form, pairing-code-width, pairing-offer-window, pairing-step, pairing-fail-cap, pairing-guard-new, pairing-guard-bump, pairing-guard-reset, pairing-offer, pairing-offer-code, pairing-claim, pairing-check, pairing-accept, pairing-code-same over tag-eq, pairing-code-at, pairing-rotating-check, pairing-table-add, pairing-table-get in lib/protocol/shrednet/pairing.chiral; the judge prog/gate-pairing.chiral and front end tools/test/pairing.sh; rows for a matching code paired both ways, a mismatch, an expired offer, widths 0, 5, 7 and 17, a zero key length, a key length past the payload's n, a nonzero byte after the key, a second pairing refused, a rotating code at the floor refused and above it accepted, a wrong rotating code then the right one at the same step refused, a run of failures across offers locked at the cap and cleared by a pairing, two offers from one guard refused at load, an unread claim counted, an expired offer and A's unfit key not counted, a reset guard offering again, a rotating pairing locked at the cap and its count cleared by a right code, the census that pairing-code-same names tag-eq, the pairing-offer-code site census; run mutants for the offer kept on mismatch, the width guard dropped, an early-exit compare, the expiry test dropped, the step floor dropped, the floor left on a rotating mismatch, the key-length test dropped, the offer cap dropped, a mismatch or an unread claim uncounted, the count kept on a pairing, the rotating cap dropped, a rotating wrong code uncounted, the count kept on a right one and the guard made copyable | shrednet/SN24, E341, E342, E385, E381, E357, shrednet/SN26, shrednet/SN34, crypto-primitives/K54, crypto-primitives/K58, clock/TI1 | SH |`
- **Size:** seven files, about 520 lines: `pairing.chiral` about 130, the judge
  about 220, the front end about 100, a subject about 50, a residue file about
  15, one `MAP.md` row and one `run_phase` line. Basis: `E401`'s seven files at
  about 350 lines over six defs (`docs/arcs/parts/shrednet-SN25.md` §6), here
  about sixteen defs with three linear values.
- **Research owed:** Bluetooth's numeric comparison and Signal's safety
  numbers, pinned, only if `SN34`'s design cites them. RFC 6238's step, RFC
  4226's lockout and NIST SP 800-63B-4's lifetime and rate limit are FD-246
  (`records/findings.md:6907`). ⚑ *Said until 2026-11-22: RFC 6238's time step
  and drift window and NIST SP 800-63B's out-of-band lifetime owed before the
  SPEC.*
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
    zero-padded, under `i64->str`, and so does a step whose FNV-1a-64 is
    negative as an `I64`; a mutant dropping the sign clear prints a `-`.
- **Related:** [[arcs/shrednet-arc]], [[arcs/parts/shrednet-SN25]],
  [[arcs/parts/shrednet-SN16]], [[arcs/parts/shrednet-SN1]],
  [[banks/attack-position]], [[banks/wire]].

## 7. Design audit, 2026-11-22

**PASS** after twelve FIXes, the position sweep's also applied to this row's
section of [[banks/attack-position]]. No author-tier FLAG. Not minted, by the
dispatch; the session runs `pack.py shrednet/SN24 --mint`. Read at `773e78a9`
against the pack bundle for `shrednet/SN24`. No probe was run and no compiler:
every claim checked is a citation, a definition or a reading of source, and
the probes owed are P1 to P4.

- **Citation truth.** Every CWE line resolves in `CVCWECSV` as Shards 4 and 11
  cite them; FD-74 §3 and §4 (`records/findings.md:2883`, `:2891`), `:627`,
  `:666`, `E381` SPEC `:170` and `:226-233`, `E401` SPEC `:170-175`,
  `poly1305.chiral:27-31` and `:232-239`, `apc.chiral:126-130` and the map and
  prelude lines read as used; the unpinned-figure grep holds (`6238` and
  `4226` match only unrelated line numbers). FIX: `party-of` is at `E385` SPEC
  `:213-225` (`mark-make` then `party-of`), not `:217-224`, and
  `mark-digest-cmp`, which decision 6 leans on, is at `:610`. FIX: §2 cited a
  bundle section; it now names the arc's banks.
- **Phantom feature.** None. `lib/protocol/shrednet/` does not exist, no bank
  holds a pairing shard, and §3 claims the compare, party, map and hash as
  existing.
- **Shape honesty.** Four shapes, distinct. FIX: Shape A's lockout cost now
  states its bound, derived: one guess per offer at 10^-6, so over n offers at
  most n·10^-6 (FD-74 §3, summed over attempts), n counted by the person; the
  denial itself is unbounded in time while a stranger reaches A in a window,
  and `SN34`'s PAKE keeps that price (PQPAKECAKE:75).
- **Decision discipline.** FIX: decision 2 derives the bound,
  10^-6 = 2^-(6·log2 10) = 2^-19.93. FIX: decision 3 and two §2 rows: the
  module imports `crypto/poly1305` as `E401` does (no crossing, 456 lines,
  `E401` SPEC `:59`), and `tag-eq`'s home is `K58`'s open part A3
  (`crypto-primitives-K58.md:452-454`), a fork and not a planned move, with
  the import following it. FIX: decision 6's generator took the remainder of a
  two's-complement `fnv1a`, negative for half the steps; the sign bit is
  cleared first, and P4 gains a negative-hash step. FIX: decision 6's rotating
  check admitted unlimited guesses within a step; the floor now rises past
  every step checked, matched or not, carrying decision 1's one compare to
  the rotating code. FIX: decision 7 read Shard 4's row backwards: a payload
  is `n` bytes at its row (`E391` SPEC `:73`), so key bytes read to its end
  take the zero padding as key; the claim now carries a key length tested
  against `n`, and that row hands the content length to the verbs. FIX:
  decision 10's note said "PAKE or both" keeps the face; only (a) does, since
  (b) and (c), the row's recommendation, each add a string the person
  confirms. FIX: decision 12 added: the module's four types are
  `CryptoForm`-first (`E341` SPEC `:27-40`), which is what makes each "said in
  the type" limit true of the `insecure` form; the wire-read and relay rows now
  name the indexed type that says it. Every DEFERRED names a roster row;
  nothing was answered for the author.
- **Mint packet.** Band UNASSIGNED, as the arc holds none. Catalog row seven
  columns, ledger row six. FIX: the catalog row's types, claim payload,
  generator and rotating check, and the ledger row's rows and mutants, follow
  decisions 6, 7 and 12.
- **Position sweep.** Shard 11 carried, sixteen classes, each answered. FIX:
  two classes added (brute force against the rotating code within a step; a
  key length past the payload) and the lockout, wire-read and relay rows
  amended, in the design and in the bank's "Shard 11, continued".
- **The relation to `records/author-calls.md:666`.** The row stays
  `unreviewed` and `SN34`'s; this design takes no option, and its face is the
  one option (a) keeps.
- **Prior art.** FD-74 read as cited. Owed, non-blocking: RFC 6238's step and
  drift and NIST SP 800-63B's out-of-band lifetime before the SPEC sets
  `pairing-offer-window` and `pairing-step`; Bluetooth's numeric comparison
  and Signal's safety numbers only if `SN34` cites them. No figure here leans
  on any of them.
- **Tier.** The design cites `.planning/SHREDNET-WALKTHROUGH.md` and
  `.planning/REACH-MODEL.md`, as the roster row and every audited `SN` design
  do. A tier note for the arc, which this row inherits.

Residue outside this file's write surface: `K58`'s part A3 to keep `tag-eq`
importable without a crossing, since `SN24` imports it beside `E401`;
`records/author-calls.md:666` to note that options (b) and (c) change
`SN24`'s face, which `SN34`'s design names.

Next step: `pack.py shrednet/SN24 --mint` by the session, then
`design-to-spec`.
