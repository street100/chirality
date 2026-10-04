---
row: crypto-primitives/K46
arc: crypto-primitives
title: signature-to-tag conversion at the receiver, folded into K45's cache law as one use arm, u-sig a s, with the original signature kept in the canonical profile
kind: law
origin: bind
req: 7, 8
status: blocked
needs-author: [N1]
updated: 2026-10-04
---

# crypto-primitives/K46: signature-to-tag conversion at the receiver

The roster cell is at `docs/arcs/crypto-primitives-arc.md:702` and is not
copied here. It carries the tag-length ⚑ of 2026-10-03 against
`records/author-calls.md:637`, which sets the converted tag at 16 B.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a receiver verifies a signature once, when it first takes a
  signed item. From then on it holds a 16 B tag under its own key, so each later
  check is one keyed call and not a signature verification. The tag says which
  check made it and who signed. It never stands where a requirement names a
  signature. Anything that travels on still carries a signature.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]], *"A keyed
  module's output is indexed by the key and the context that produced it, so
  use under the wrong key or in the wrong context does not construct"*
  (`docs/arcs/crypto-primitives-arc.md:162-163`). The converted tag is such an
  output, and its context includes the signer. It also serves requirement 7
  (`:145-146`): no asymmetric operation runs per hop or per parcel, and the
  conversion is what moves the signature check off every later use.
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is
  chirality's own, post-quantum"* (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank.** No bank names a cache, a converted signature or a cached verdict.
  `K45`'s census found the same (`docs/arcs/parts/crypto-primitives-K45.md:44-55`)
  and built no bank. That census is the nearest thing to a bank this concept
  has, and the rows below reuse it. Building a bank is outside this run's write
  surface. The bank is owed with `K45`'s mint, since the law is what would make
  "cache" one concept.

| what exists | where | rung | reached by |
|---|---|---|---|
| the cache law: Shape B, a 16 B `x-cache` tag at `0x85` under the owner's cache key (an `E216` edge) over `(obj, vid, vver, ep, use, rung)`; `check` rebuilds the record from current state | `docs/arcs/parts/crypto-primitives-K45.md:186-198`, `:239-251` | DESIGNED, `status: blocked` on its N1, `records/author-calls.md:630` | this row |
| the law's clause 3: a fact composes at its recorded rung and meets no requirement that names a signature | `docs/arcs/parts/crypto-primitives-K45.md:245-246` | DESIGNED | this row |
| the law's clause 6: *"Creating an entry never destroys the evidence it caches, where that evidence may travel on"* | `docs/arcs/parts/crypto-primitives-K45.md:250-251` | DESIGNED | this row |
| `K45`'s Q9 hands this row *"the conversion's own form"* | `docs/arcs/parts/crypto-primitives-K45.md:275` | DEFERRED to here | this row |
| `use` is a closed sum inside the record, *"which check's fact this is"* | `docs/arcs/parts/crypto-primitives-K45.md:165`, `:260` | DESIGNED; no arm written | this row's arm |
| the rung rides as a value until the grade carrier lands | `docs/arcs/parts/crypto-primitives-K45.md:278`, queue row `GS2` | owed, no roster row | this row's rung |
| `E212`'s site row: *"a converted signature, `K46`"* at `x-tag t128`, 128 bits | `docs/arcs/parts/crypto-primitives-K27.md:146`; `docs/elements/catalog.md:661` | DESIGNED; ledger `design` (`docs/elements/ledger.md:483`) | this row |
| `E207`'s `DuplexUse` arms `0x80` to `0x84`, and the rule that each consumer adds its arm with its row | `docs/arcs/parts/crypto-primitives-K23.md:184-192`, `:218-223` | DESIGNED, SPEC written; ledger `design` (`docs/elements/ledger.md:478`) | `K45`'s `x-cache` |
| a second design claiming `0x85`: `K6`'s `x-root` | `docs/arcs/parts/crypto-primitives-K6.md:215`, `:285` | DESIGNED, `status: blocked` | collides with `K45`'s `x-cache` |
| the bind-and-check set, whose `sig` mode *"gives the one that travels"* and `mac` mode the local tag | `records/findings.md:2786-2794`, `:2792` (FD-72 §5) | a research finding | `K45`, this row |
| tag everything, sign what travels, a tag meets no requirement that names a signature | `records/author-calls.md:618`, ruled | ruling | this row |
| the rung is a grade, and composition takes the weaker | `records/author-calls.md:616`, ruled | ruling | this row |
| 16 B for a cached verdict; a short tag is always the keyed permutation's | `records/author-calls.md:637`, ruled | ruling | the arc cell's ⚑ |
| canonical is the most hardened profile, and a lighter profile is a written, configurable line | `records/author-calls.md:605`, `:625`, ruled | ruling | N1's recommendation |
| where conversion may run: (a) the receiver only, (b) any trusted boundary under a shared key, (c) the receiver by default and a group tag as its own weaker tier | `records/author-calls.md:631` (from `.planning/CRYPTO-OPTIMIZATION.md:407-422`) | **`unreviewed`**, a register row | this row's cell scopes it to the receiver |
| a tag convinces only its key's holders, and every holder can forge one | `.planning/CRYPTO-OPTIMIZATION.md:192-196`; `.planning/CRYPTO-TRANSLATION.md:343-354` | the planning tier | `:631` |
| the signature: translation and settle stateful against stateless; the staircase | `docs/arcs/crypto-primitives-arc.md:209`, `:210` (`K8`, `K9`), both `open` | absent | the verification this row consumes |
| the first named producer: the publication record's fourth field, *"the signature over the three fields above"*; *"After first taking, `K46` may convert the signature to a tag. Anything that travels on carries the signature"* | `docs/arcs/parts/crypto-primitives-K42.md:250`, `:255-256` | DESIGNED, `status: blocked` | this row |
| a signer key's rotation and revocation: no row, no ruling; `K42`'s Q7 | `docs/arcs/parts/crypto-primitives-K42.md:135`, `:297`; `records/author-calls.md:705` | **`unreviewed`** | the death of a converted entry when its signer is revoked |
| the five position classes; public-key work at pairing and ceremony only | `.planning/REACH-MODEL.md:507-513` | the planning tier | requirement 7 |
| tiered certificates: *"name it, so a reused-signature is never mistaken for a fresh proof"* | `docs/definitions/certificate-discipline.md:60-64` | settled doc | the rung |
| the measurement the saving needs: a signature verification against a tag check | `docs/arcs/crypto-primitives-arc.md:742-744` | owed | the saving |
| any signature or conversion code in `lib/` | `lib/crypto/` holds `chacha.chiral`, `keccak-p.chiral` and `poly1305.chiral`; the only "verify" is Poly1305's tag (`lib/crypto/poly1305.chiral:232`) | absent | — |

**Prior art.** FD-116 (`records/findings.md:4059-4070`, research `KO1`) is
the precedent this row lacked. Linux EVM verifies an asymmetric signature once
and then rewrites it as an HMAC under the machine's one key, at 21 B
(`:4063`, `:4070`). It never converts a signature the signer declared
portable (`:4063`), which is `:618`'s split, decided by the signer in advance.
**Conversion overwrites the original proof**, so the item cannot travel on
with it unless it was kept apart (`:4070`). EVM's tag does not record which
check made it (`:4067`). No pinned kernel source mentions revocation
(`:4065`), so no published conversion kills a tag when its signer is revoked.
Android fs-verity, macOS code signing, Windows Code Integrity and apt's
Release verification were searched for and not pinned (`:4067`). No research
is owed by this row beyond `KO1`, which has run.

## 3. The delta

`K45`'s law already settles most of the conversion:

- the tag's length, construction, label and key (`K45` Shape B);
- the rung inside the entry and the bar on a signature requirement (clause 3);
- the death rule, which applies when any bound field moves (clause 4);
- that conversion never destroys evidence that may travel on (clause 6).

What is missing once that is subtracted:

1. **The `use` arm.** `K45` names `use` a closed sum and writes no arm. A
   converted signature needs `u-sig a s`:
   - `a` is the scheme's `alg`, a closed sum, abstract until `K8` settles it;
   - `s` is the signer key's name.

   Without `s`, the cached fact cannot say who signed, and a later check that
   asks for one signer would accept an item another signer signed.
2. **What the receiver keeps.** Clause 6 bars destroying evidence *"where that
   evidence may travel on"*. It does not say who decides that, or whether
   the canonical profile ever drops a signature. On that answer hangs the
   row's own headline saving. Stored proof falls from 7,856 B or ~49,856 B to
   16 B only if the signature is dropped. If it is kept, stored proof rises by
   16 B per item and the saving is per check alone. FD-116 shows the published
   answer, drop unless the signer declared the item portable.
3. **A revoked signer.** Clause 2 rebuilds the record from current state.
   So once `s` sits in the record, an entry made under a signer the receiver
   no longer accepts fails to rebuild, and therefore fails. That holds only if
   the receiver's accepted-signer state is part of "current state". The
   signal that a signer was revoked is `K42`'s Q7, open at
   `records/author-calls.md:705`.
4. **Position.** The verification runs once, at the receiver's first taking,
   which `K42` places there (`docs/arcs/parts/crypto-primitives-K42.md:255`).
   The later check is one keyed call and may sit at any position requirement
   7 allows. Nothing states that pairing for this row.

**Verdict:** a real delta, and a small one. It is one `use` arm, one retention
clause and one reading of clause 2. None of it constrains another `K45`
consumer, and none of it needs a type, key or label that `K45` lacks. So the
row **closes into `K45`'s element** and mints nothing of its own (§6). The
retention clause is N1. The verifier's version inside `vid`/`vver` is `K45`'s
N1 (`records/author-calls.md:630`), which this row sits under.

## 4. The shapes

These hold in every shape below. The signature verified is abstract (`K8` and
`K9` are open), and the tag is 16 B by `:637`. Conversion runs at the
receiver under its own key, as the row cell scopes it. That holds under each
option of `:631`, since all three admit the receiver.

### Shape A: folded into `K45`, as the arm `u-sig a s`

- **Form:**
  - `convert` is `K45`'s `bind`, called with `use = u-sig a s`. Its input is
    the witness a `K9` verification returns.
  - Checking later is `K45`'s `check`. It returns `Cached (u-sig a s) r`,
    where `r` is the verification's rung.
  - The signature is kept beside the item, or dropped only where a profile's
    line allows it (N1).
  - The arm adds `a`, about 1 B, and `s`, the 24 B `SeamName` under `K42`
    Shape A. That takes the record from about 68 B to about 93 B of
    associated data. This is arithmetic and unmeasured, and the record is
    rebuilt rather than stored.
- **Costs:**
  - one arm in `K45`'s `use` sum, and one clause in its law;
  - nothing beyond `K45`'s own costs: one 16 B tag per item and one duplex
    call per check;
  - the signature's bytes per item, wherever it is kept.
- **Forbids:**
  - a converted fact checking under a different signer, scheme, rung or
    owner key;
  - a converted fact meeting a signature requirement (`:618`, clause 3).
  - **It does not forbid** dropping a signature that some later forward
    would need, if a profile allows the drop. N1 decides that.

### Shape B: its own element over `K45`

- **Form:** Shape A's arm, plus a `Converted` type that pairs the tag with a
  sum `Kept sig | Dropped`. `Kept sig` is the only way back to a `sig` in
  FD-72's `sig` mode (`records/findings.md:2792`). It also adds a declared
  position for `convert`.
- **Costs:** a second element, catalog row, SPEC and gate for about 20 lines
  of logic. The `Converted` type duplicates clause 6, which `K45`'s witness
  already carries.
- **Forbids:** what A forbids, plus a forward from a `Dropped` item, by type.
  That property is real. It belongs to the forwarding side, which `:618`'s
  *"careful scheme for signing actions"* owes a design, and not to the
  conversion.

### Shape C: EVM's form, overwrite unless the signer declared portable

- **Form:** after verification, the receiver keeps the tag and discards the
  signature, unless the signature declares the item portable
  (`records/findings.md:4063`).
- **Costs:** a portable flag inside the signed bytes. That puts a field into
  the signature's format, which is `K8`'s, still open.
- **Forbids:** forwarding a non-portable item with its original signature. A
  forward must then be re-signed by the receiver, which drops the original
  signer. Any requirement that names that signer, such as `K42`'s
  publication record (`docs/arcs/parts/crypto-primitives-K42.md:250`),
  becomes unmeetable downstream. It is the only shape that delivers the row's
  stored-proof saving by default.

## 5. The call

- **Chosen: Shape A.** Everything this row adds is an arm in `K45`'s closed
  `use` sum or a clause `K45` already half-states (clause 6). `K45`'s Q9 hands
  over the conversion's form and nothing else
  (`docs/arcs/parts/crypto-primitives-K45.md:275`). Shape B's extra type
  belongs to the forwarding scheme `:618` owes, and Shape C puts a field into
  `K8`'s unsettled format. Whether the canonical profile keeps the signature
  is N1. The shape stands under either answer, since only the retention
  clause's text changes.
- **The conversion, as the mint states it inside `K45`:**
  1. A converted signature is `K45`'s entry with `use = u-sig a s`, made only
     from the witness of a passing verification of scheme `a` under signer
     `s`, at that verification's rung.
  2. `check` rebuilds `s`'s acceptance from current state. An entry under a
     signer the receiver no longer accepts does not rebuild. What revokes a
     signer is `K42`'s Q7.
  3. Retention: by N1. Recommended: the canonical profile keeps the original
     signature, sealed with the item under `key-custody/KC81` when held
     outside registers. Dropping it is a lighter profile's written line, and
     only for an item that profile declares will never travel.
  4. The verification runs once, at the receiver's first taking. Each later
     check is one keyed call and adds nothing asymmetric at any position.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1162-1167`):

| placement | here |
|---|---|
| type indices | `K45`'s: the key brand with the cache edge, `x-cache`, and `use = u-sig a s`, with `s` a `SeamName` term |
| grades | in: the rung of the verification. Out: the same rung, never a signature's. 128-bit tag, fixed by the arm |
| witness | `Cached (u-sig a s) r`, or `K45`'s typed refusal |
| effects | `K45`'s: `bind` and `check` read the key. The verification's effects are `K9`'s |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the canonical profile keep the original signature after conversion? | **NEEDS-AUTHOR (N1)** | below. Clause 6 leaves *"may travel on"* undecided, and `:618` allows both re-signing and carrying the original. The answer decides whether the row's stored-proof saving exists in canonical |
| 2 | Its own element, or folded into `K45`? | RESOLVED, folded | Shape A's reason above. `K45` Q9 (`docs/arcs/parts/crypto-primitives-K45.md:275`); the one-element rule, *"Where two parts constrain each other, one element covers both"* |
| 3 | Tag length and construction | RESOLVED | 128 bits under `:637`, the keyed duplex under `:639`, both through `K45` Shape B |
| 4 | Label: `x-tag t128` as `E212`'s site row says, or `x-cache` | RESOLVED, `x-cache` | the fold puts the converted signature under `K45`'s arm (`docs/arcs/parts/crypto-primitives-K45.md:228-232`). `E212`'s site row at `docs/arcs/parts/crypto-primitives-K27.md:146` drifts and is owed a revisit when `K45` mints |
| 5 | Where conversion may run | not this row's | `records/author-calls.md:631`, `unreviewed`. The row cell holds the receiver alone, which (a), (b) and (c) all admit, so the shape does not wait on it. A group tag under (c) would be another arm at its own rung. That arm is unrostered, and the call stays open |
| 6 | Whether the verifier's version is bound | inherited, NEEDS-AUTHOR on `K45` | `K45`'s N1, `records/author-calls.md:630`. Under (a) a new signature verifier kills every converted entry |
| 7 | The signature scheme `a` and the verification witness | DEFERRED(`crypto-primitives/K8`, `K9`) | both `open` (`docs/arcs/crypto-primitives-arc.md:209-210`) |
| 8 | What revokes a signer, and how the receiver learns of it | DEFERRED(`crypto-primitives/K42`) | its Q7, `records/author-calls.md:705`, `unreviewed`. This row supplies only clause 2's reading |
| 9 | The signer's name: its type and length | DEFERRED(`crypto-primitives/K42`) | Shape A's `SeamName`, 24 B (`E217`) |
| 10 | Sealing a kept signature and its entry outside registers | DEFERRED(`key-custody/KC81`) | as `K45` Q7 |
| 11 | The rung's carrier as a grade | owed: queue row `GS2`, no roster row | as `K45` Q12. Until it lands, the rung is a value and a converted tag's refusal at a signature requirement is a runtime refusal |
| 12 | The saving, measured | owed: `docs/arcs/crypto-primitives-arc.md:742-744` item 4 | a signature verification against a tag check, unmeasured on both sides |
| 13 | `0x85` claimed twice, `K45`'s `x-cache` and `K6`'s `x-root` | reported, not this row's | `docs/arcs/parts/crypto-primitives-K45.md:189`; `docs/arcs/parts/crypto-primitives-K6.md:215`. Both are unminted. The second to mint takes the next free tag under `E207`'s rule |

### NEEDS-AUTHOR N1, verbatim

> **Whether the canonical profile keeps a signature after converting it to a
> tag at the receiver.** `records/author-calls.md:618` ruled *"tag everything,
> and sign traveling"*, and `crypto-primitives/K45`'s clause 6 says creating a
> cache entry never destroys evidence *"where that evidence may travel on"*.
> Neither says who decides an item will never travel. **In plain words.** A
> receiver checks a signature once and keeps a cheap 16-byte tag for every
> later check. Does it also keep the signature? Keeping it costs the
> signature's bytes per item: 7,856 B at SLH-DSA-128s and ~49,856 B at
> SLH-DSA-256f, on the published sizes. Dropping it is where the row's
> ~491x and ~3,116x storage saving comes from, but a dropped item can only be
> forwarded re-signed by the receiver, which loses the original signer.
> Linux EVM drops it unless the signer marked the file portable
> (`records/findings.md` FD-116). **Options.** (a) the canonical profile
> always keeps it, and dropping is a lighter profile's written line for items
> that profile declares will never travel; (b) the signer decides, through a
> portable flag inside the signed bytes, EVM's form, which puts a field into
> the signature format `K8` has not settled; (c) the receiver decides per item
> at receipt, and a later forward re-signs. **Recommended:** (a). Canonical is
> the most hardened profile (`:605`, `:625`), a kept signature costs bytes and
> no security, and a dropped one makes any downstream requirement that names
> the original signer unmeetable. The cost is that in canonical the row saves
> one signature verification per later check and no storage. The storage
> saving becomes the lighter profile's.

## 6. The mint packet

- **Elements:** none of its own. The row folds into `K45`'s element. The arm,
  the clause and the reading of clause 2 constrain only `K45`'s record and
  witness, so they mint with it. `K45`'s mint carries them, through a
  `revisit` of `docs/arcs/parts/crypto-primitives-K45.md` that adds §5 clauses
  7 to 9 below and amends its catalog and ledger rows. That revisit is the next
  step and is not done in this run. When `K45` mints with them, the roster row
  goes to `closed`, element `—`, pointing at `K45`'s number. The arc file is
  unchanged by this run.
- **Band:** `UNASSIGNED`, as `K45`'s. The arc reserves none.
- **What `K45`'s catalog row gains,** appended to its rationale verbatim:
  `Its first use arm is u-sig a s, a converted signature: made only from a passing verification of scheme a under signer s at that verification's rung, rebuilt only while the receiver accepts s, and never standing where a signature is required (records/author-calls.md:618). The original signature is kept in the canonical profile, by crypto-primitives/K46's N1. Linux EVM's conversion, FD-116, keeps no signer, rung or original.`
- **What `K45`'s ledger row gains,** in its description cell, verbatim:
  `…, bind and check returning Cached u r, the u-sig a s arm for a converted signature, and the death-by-binding rule`
- **`K45` §5 clauses this adds**, numbered after its six:
  7. `u-sig a s` is made only from a passing verification's witness, at its
     rung.
  8. `check` on a `u-sig` entry rebuilds `s`'s acceptance from current state.
  9. Retention of the original signature is by `K46`'s N1.
- **Size:** an estimate, unmeasured. About 15 to 25 lines in `K45`'s module:
  one arm, its encoding in the record, and the acceptance read in `check`. Its
  gate gains three fixture rows, about 30 lines: a different signer fails, a
  different scheme fails, and a `u-sig` entry offered where a signature is
  required is refused. The basis is `K45`'s own estimate of 120 to 180 lines
  for six fields and `bind`/`check`
  (`docs/arcs/parts/crypto-primitives-K45.md:313-320`). The verification
  itself is `K9`'s and is not counted.
- **Blocked on:** N1 here, `K45`'s N1 (`records/author-calls.md:630`), and
  `K45`'s own mint. Building waits on `K9`, and on `E207`, `E212`, `E214` and
  `E216` being built.
- **Owed outside this run:** a register row in [[records/author-calls]] for
  N1. A revisit of `E212`'s site row, which names `x-tag t128` where the fold
  puts `x-cache`. A tag for one of the two `0x85` claimants, Q13.
- **Related:** `K45`, `K42`, `K8`, `K9`, `K27`, `K23`, `K6`;
  `key-custody/KC81`; [[records/findings]] FD-72, FD-116;
  `records/author-calls.md:616`, `:618`, `:630`, `:631`, `:637`, `:705`.

Every `E#` named here is already minted.
