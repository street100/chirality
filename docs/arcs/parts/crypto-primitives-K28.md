---
row: crypto-primitives/K28
arc: crypto-primitives
title: the `alg` field: which digest a mark names, as a closed sum the verifier reads, so the digest can change without invalidating every mark ever written. `.planning/REACH-MODEL.md` §3 puts it first in the record. What an arm costs, what a build that does not hold an arm does, and whether this is the same dispatch `.planning/CRYPTO-TRANSLATION.md` `T8` asks about for representations ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:637` to `:639`.** The closed sum names one construction per carrier: the keyed name and the seam name under `K5`, the commitment under `K50`, each its own type (`:638`), and every tag the keyed permutation's (`:637`). A second arm is a migration over time, the field's stated purpose; a second keyed arm live at once is a profile's Farfalle option, which `:639` admits only on a measured need.
kind: decision
origin: new
req: 2; reads 1, 3
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K28: the `alg` field: which digest a mark names, as a closed sum the verifier reads, so the digest can change without invalidating every mark ever written. `.planning/REACH-MODEL.md` §3 puts it first in the record. What an arm costs, what a build that does not hold an arm does, and whether this is the same dispatch `.planning/CRYPTO-TRANSLATION.md` `T8` asks about for representations ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:637` to `:639`.** The closed sum names one construction per carrier: the keyed name and the seam name under `K5`, the commitment under `K50`, each its own type (`:638`), and every tag the keyed permutation's (`:637`). A second arm is a migration over time, the field's stated purpose; a second keyed arm live at once is a profile's Farfalle option, which `:639` admits only on a measured need.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** each carrier that names a value by a digest states which
  construction made that digest, as a closed sum of its own with one live arm.
  A verifier checks a digest under the arm it names and under no other, and a
  carrier holds one arm and one digest, never a set. A later arm is a migration
  that leaves marks under the earlier arm checkable for as long as a build keeps
  that arm. The row also has to state what an arm costs, what a build without
  an arm does, and whether this dispatch is `T8`'s.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], "The permutation
  is a family parameterized only where the mathematics is, and a target below
  its floor fails to construct" (`docs/arcs/crypto-primitives-arc.md:102`). The
  roster puts the row on 2 (`:229`). Its share is the amended observable at
  `:106`: no entry point takes a capacity, a rate, a suffix or a round count.
  `alg` is the one place a mark names its construction, so an arm names a fixed
  instance and carries no parameter. The row also reads requirement 1, since
  each arm is a translated primitive (`:98`), and requirement 3, since each arm
  needs its own gate (`:107`).
- **Goal:** [[goals/own-web]], condition 4 (`docs/arcs/crypto-primitives-arc.md:11-13`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none. No file under `docs/banks/` names `alg`, digest agility or a
  mark's algorithm. A grep of `docs/banks/*.md` for `alg`, `agility` and
  `closed sum` on 2026-10-04 returned only dispatch in other senses
  (`docs/banks/effect-and-alarm.md:192`, `docs/banks/capability.md:169`). K5's
  design already records that a mark bank is owed
  (`docs/arcs/parts/crypto-primitives-K5.md:39-44`), and this row's shards are
  the mark's. This run's write surface does not cover building that bank.

| what exists | where | rung | reached by |
|---|---|---|---|
| `alg`, "which digest, a closed sum", read by the verifier; "Carrying it lets the digest change without invalidating every mark ever written" | `.planning/REACH-MODEL.md:69` | DESIGNED | `K5`, this row |
| the mark names the configuration, so verification needs "the machine alone", with "no downgrade surface because there is no negotiation" | `.planning/CRYPTO-MODEL.md:346-358` | DESIGNED | this row |
| **`SeamMark` holds `(alg SeamAlg)` and `(DomMark i)` holds `(alg DomAlg)`, and "Each `alg` sum carries one arm today"** | `docs/arcs/parts/crypto-primitives-K5.md:147-151` | minted, `E217` at `design` | `E217` |
| K5's question 12, "`alg`'s migration: what a second arm costs, what a build lacking an arm does", DEFERRED to this row | `docs/arcs/parts/crypto-primitives-K5.md:279` | DESIGNED | this row |
| E217's catalog row: "a mark is SeamMark or DomMark i, each holding alg, the name, size and chunk" | `docs/elements/catalog.md:666` | catalog | `E217` |
| E217's ledger row: `mark`, `design`, no SPEC | `docs/elements/ledger.md:488`; `docs/elements/specs/` holds no `E217` file | design | — |
| a reference carries the name alone. "Every reference, ask, parcel check and holdings summary handles the name alone"; the 64 B commitment is touched at publication, at first taking and by witnesses | `records/author-calls.md:638`, ruled, reading confirmed | ruled | `K5`, `K50`, this row |
| one permutation, one keyed mode: the 12-round duplex for tags and keystream, 24 rounds for the unkeyed commitment and derivation; Farfalle only "as a profile's option" on a measured serial need | `records/author-calls.md:639` | ruled | `K19`, this row |
| the commitment at capacity 512, SHAKE256 read to 64 bytes | `records/author-calls.md:670` | ruled | `K50` |
| a tag's length "carried in the type", made by the keyed permutation | `records/author-calls.md:637` | ruled | `K27` (`E212`) |
| `Commit`, one record over 64 B with no `alg` field; K50's question 10, "The commitment's arm in `alg`", DEFERRED to this row | `docs/arcs/parts/crypto-primitives-K50.md:164-170`, `:277` | designed, `status: blocked` | `K50` |
| K50's census reading of this row: "`alg` names one construction per carrier, the commitment under `K50`" | `docs/arcs/parts/crypto-primitives-K50.md:84` | DESIGNED | `K50` |
| `T8`: whether a representation is selected at runtime or fixed per moduleset, since `CRYPTO-MODEL` §8 promises to verify any mark | `.planning/CRYPTO-TRANSLATION.md:590` | open | `records/author-calls.md:632` |
| :632 recommends (b), each target profile states its instruction level, and "Option (b) also answers ... `T8`: a representation is fixed per target" | `records/author-calls.md:632`, unreviewed | open | `K13`, `K14` |
| a representation is admitted only if it agrees with the plain form under the differential | `docs/arcs/crypto-primitives-arc.md:215-216` (`K14`, `K15`) | DESIGNED | `K14` |
| the width is ruled: Keccak-f[1600] alone on every target | `records/author-calls.md:78` | ruled | every arm |
| code trusted by its digest; a pin's digest is one a builder cannot collide | `docs/arcs/parts/crypto-primitives-K65.md:20-21` | designed, `status: blocked` | `K65`, `enforcement/N36` |

**Prior art, from pinned rows.** I ran no new research.

| system | how the algorithm is named | what a verifier does with more than one | pin |
|---|---|---|---|
| multihash, IPFS CID | a varint function code, then the length, then the digest, `MULTIHASH:54` | any registered function, and "Agility is the stated design goal" with no security level stated | `records/findings.md:1282` (FD-52) |
| OCI descriptor | `<alg>:<hex>`, `sha256` recommended, `blake3` and `sha512` registered | one algorithm per descriptor | `records/findings.md:1283` (FD-52) |
| Git's SHA-256 transition | one `objectFormat` per repository, with a `compatObjectFormat` reached through a translation table (`GITHASHTRANS:150-158`, `:343-345`) | a repository names one format, and old names are translated, never matched under either algorithm | `records/findings.md:1281` (FD-52); pin `GITHASHTRANS` |
| in-toto DigestSet | several algorithms per subject; INTOTODIGEST:145 "Two DigestSets SHOULD be considered matching if ANY acceptable field" | **the weakest accepted algorithm sets the bound**; FD-112's bearing reads "a pin must name exactly one algorithm" | `records/findings.md:3956`, `:3972` (FD-112) |
| Subresource Integrity | several `sha*` values on one element | user agents limit themselves to collision-resistant algorithms | `records/findings.md:1286` (FD-52) |

### Probes, 2026-10-04

I wrote five scratch programs in the scratchpad, compiled and ran each with
`bin/chirality run` and a `compile-main` def, then deleted them. P1, P3 and P4
share a head: `(data SeamAlg () (shake256-n24))`,
`(data DomAlg () (duplex12-n16))`, the `Chunk` sum K5 used, and
`(data SeamMark () (seam-mark (alg SeamAlg) (size I64) (chunk Chunk)))`.

| # | form | result |
|---|---|---|
| P1 | a seam mark built with its one arm, and a `case` over the arm returning its name length | lowers and runs, exit 24 |
| P2 | `SeamAlg` given a second arm, `next-n24`, with a `case` that covers only the first | `load: non-exhaustive case` |
| P3 | a `SeamMark` built with `DomAlg`'s arm `duplex12-n16` | `load: duplex12-n16 checked against a different data type` |
| P4 | P2's two arms with both covered, dispatched on the second | lowers and runs, exit 25 |
| P5 | a parse from a tag `I64` to `(known SeamAlg)` or `(unknown t)`, given tag 2 | lowers and runs, exit 2, the `unknown` branch |

Three results follow. A carrier's sum refuses another carrier's arm at load
(P3). Adding an arm breaks every verifier site that does not handle it, at load
(P2), and that site compiles once it does (P4). A build that lacks an arm reads
a tag for it as `unknown` and has no value of that arm to dispatch on (P5).

**Two drifts, both in the agent tier, which this run does not write.**
`.planning/CRYPTO-MODEL.md:353` has the mark naming "the configuration" so that
a large node verifies a small node's output. That predates `:78`, which leaves
one width, and `:639`, which leaves one keyed mode, so no second configuration
exists for an arm to name. `.planning/REACH-MODEL.md:69` has `alg` crossing to
the verifier with every mark. Under `:638` a reference carries the name alone,
so a mark's `alg` is held by the asker and does not ride a reference.

## 3. The delta

E217 already holds the carrier this row asks for: one closed sum per mark
type, one arm each (`docs/arcs/parts/crypto-primitives-K5.md:149-151`). P1
and P3 show it builds today, and it refuses a cross-carrier arm. The rest is
four rules and one arm, and none of them is a new element:

1. **The commitment has no `alg`.** `Commit` is 64 bytes with no field naming
   its construction (`docs/arcs/parts/crypto-primitives-K50.md:164`), and K50
   left its arm to this row (`:277`).
2. **No rule for one algorithm per carrier.** Nothing in E217's design says
   that a mark holds exactly one digest under exactly one arm, or that a
   verifier checks only under the named arm. FD-112 shows what happens without
   that rule: the weakest accepted algorithm sets the bound.
3. **No rule for what a build without an arm does, or what an arm costs.** K5
   deferred both (`:279`).
4. **No answer to `T8`.**
5. **No rule for how a bare reference's arm is known during a migration.** A
   reference carries the name alone (`:638`). While two arms of one carrier are
   live, a 24-byte name is ambiguous between them. With one arm per carrier
   today the question does not arise, but it is the case the field exists for.

**Verdict:** a delta of rules, and it closes into E217 and K50. No new element
is minted. Items 1 to 4 are resolved below. Item 5 is NEEDS-AUTHOR.

## 4. The shapes

### Shape A: one closed sum per carrier, one arm live (E217's shape, extended to `Commit`)

- **Form:** `SeamAlg`, `DomAlg` and a new `CommitAlg`, each a closed sum with
  one arm today: `shake256-n24` over `g-seam-name`, `duplex12-n16` over
  `x-name`, and `shake256-n64` over `g-commit`. Each sum sits in its own
  carrier's record, and each arm names a fixed instance, label and length with
  no parameter. A record holds one arm and one digest.
- **Costs:** three sums where one might be expected. Each new arm brings a full
  construction: its translation (requirement 1), its gate (requirement 3), and
  code in every build that keeps it. Every `case` over the sum must handle the
  arm, or the build fails at load (P2).
- **Forbids:** a mark naming another carrier's construction (P3); a verifier
  site that ignores a live arm (P2); and a digest set, since the record has one
  `alg` slot and one name slot.

### Shape B: one shared `Alg` sum across every carrier

- **Form:** a single `(data Alg () (shake256-n24) (duplex12-n16) (shake256-n64))`
  read by every mark and by the commitment.
- **Costs:** a `SeamMark` could hold `duplex12-n16`, so P3's refusal is lost and
  becomes a run-time check. This collides with "each its own type" (`:638`;
  `docs/arcs/crypto-primitives-arc.md:229`).
- **Forbids:** less than Shape A.

### Shape C: no `alg` field, the type is the algorithm

- **Form:** `SeamName` is defined as SHAKE256 of `g-seam-name` at 24 B, so a
  migration is a new type, `SeamName2`, and new sites.
- **Costs:** a holder cannot keep old and new marks in one field. Every store
  of marks splits in two at a migration, which defeats the field's stated
  purpose (`.planning/REACH-MODEL.md:69`). It also drops a field that
  `REACH-MODEL` §3 and E217's catalog row both name.
- **Forbids:** any dispatch at run time, including the legitimate one during a
  migration.

### Shape D: a digest set, any one matching field accepted

- **Form:** in-toto's DigestSet (INTOTODIGEST:145).
- **Costs:** the bound is set by the weakest algorithm accepted
  (`records/findings.md:3956`), and each reference grows by one digest per
  algorithm, against `:638`'s 24 B.
- **Forbids:** nothing that Shape A does not, and it gives up the bound. I list
  it only because the published practice exists.

## 5. The call

- **Chosen: Shape A.** E217 already holds it for two carriers, and it builds
  today (P1). It keeps the cross-carrier refusal (P3), which Shape B loses. It
  keeps the migration that Shape C drops. It holds one algorithm per carrier,
  which Shape D gives up. That last property is FD-112's rule, held by the
  record's structure rather than by verifier policy.

**What an arm costs.** Each arm is one construction a build carries in full:
its translation, its gate rows and its code. Each `case` over the sum has to
handle it (P2). While two arms of one carrier are live, a verifier that holds
both accepts marks under both, so the bound for that carrier is set by the
weaker of the two. FD-112's rule applies to the build, not just to the record:
the bound is set by the weakest arm a build keeps. A migration ends when the old
arm is removed from the sum, and from then on that build has no value of the
old arm.

**What a build without an arm does.** The arm does not exist in that build's
sum. A tag read for it parses to `unknown` (P5) and is refused, and nothing is
recomputed under a guessed construction. Marks under that arm stay valid
wherever a build keeps it. The first ones lost are on builds that removed it.

**`T8` is a different dispatch.** `alg` names *what* is computed, and its arms
give different digests over the same content. A representation names *how* it
is computed, and K14 admits one only when it agrees byte for byte with the plain
form under K15's differential (`docs/arcs/crypto-primitives-arc.md:215-216`). So
two representations of one arm produce one digest. `alg` cannot tell them apart
and has no reason to, and a representation never appears in a mark. Whatever
`:632` rules for `T8` leaves this row as it is.

**Tags.** A tag is not a mark, and its construction is fixed by `:637` and
`:639`. It carries no `alg`. A profile's Farfalle option under `:639` would be a
second keyed construction. It would arrive as a new `DomAlg` arm only if it
named values, and as a profile change, not a field, if it only tagged them.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier | RESOLVED | Shape A, as E217 already holds it (`docs/arcs/parts/crypto-primitives-K5.md:149-151`); "each its own type" (`records/author-calls.md:638`); P1, P3 |
| 2 | The commitment's arm, K50 question 10 | RESOLVED | `CommitAlg`, one arm `shake256-n64` over `g-commit` at capacity 512 (`records/author-calls.md:670`), a field of K50's record. Writing it into K50's design is a `revisit` of `docs/arcs/parts/crypto-primitives-K50.md`, which is owed, and this run does not do it |
| 3 | One algorithm per carrier | RESOLVED | a record has one `alg` and one digest, and a verifier checks only under the named arm; the bound is set by the weakest arm a build keeps (FD-112, `records/findings.md:3956`, `:3972`) |
| 4 | What an arm costs; what a build without one does | RESOLVED | as stated above; P2, P4, P5. This answers K5's question 12 (`docs/arcs/parts/crypto-primitives-K5.md:279`) |
| 5 | Whether this is `T8`'s dispatch | RESOLVED, no | a representation is admitted only on agreement (`docs/arcs/crypto-primitives-arc.md:215-216`), so it never changes a digest; `T8` stays with `records/author-calls.md:632`, which this run leaves unanswered |
| 6 | Whether a tag carries `alg` | RESOLVED, no | the construction is fixed by `:637` and `:639`; a tag is not a mark |
| 7 | How `alg` is encoded on the wire, where it is carried at all | no row | the mark's wire form is `.planning/REACH-MODEL.md` §10's envelope, and goal condition 3 holds no arc (`docs/arcs/parts/crypto-primitives-K5.md:281`) |
| 8 | **How a bare reference's arm is known while two arms of one carrier are live** | **NEEDS-AUTHOR** | below |

### NEEDS-AUTHOR

> **Q8. During a digest migration, how does a verifier given a bare 24-byte or
> 16-byte name know which construction made it?** `:638` has every reference
> carry the name alone, so `alg` does not ride a reference. With one arm per
> carrier that costs nothing. Once a second arm is live, a bare name could come
> from either. **Options.** (a) A profile names one live arm per carrier at each
> seam, and a migration is a profile change. For a window, values are published
> under both names, and old names are mapped to new ones by a table, as Git's
> SHA-256 transition does (`GITHASHTRANS:150-158`, `:343-345`). A verifier never
> tries two arms on one name. (b) Each reference carries a one-byte arm tag, at
> 25 B and 17 B instead of `:638`'s 24 and 16. (c) A verifier tries every arm
> it holds, which is in-toto's any-field match and lets the weaker arm set the
> bound (FD-112). **Recommended:** (a). It keeps `:638`'s byte counts, puts no
> choice in the reference, so there is nothing to negotiate
> (`.planning/CRYPTO-MODEL.md:356-357`), and stays within FD-112's rule of one
> algorithm per check. Its cost is a translation table for the length of each
> migration window.

`status: blocked`. Q8 needs a row in [[records/author-calls]]. That file is
outside this run's write surface, so the row is owed and not written. No open
call was answered by this run.

## 6. The mint packet

- **Elements:** none. §3 closes the row into `E217` for `SeamAlg` and `DomAlg`,
  and into `crypto-primitives/K50`, designed and unminted, for `CommitAlg`. A
  separate `alg` element would mint a type E217 already holds.
- **Band:** not applicable.
- **Catalog row:** none.
- **Ledger row:** none.
- **What E217's SPEC reads from here** (`design-to-spec` on E217 is its next
  stage, `docs/elements/ledger.md:488`), each check with the mutant it
  convicts:
  1. Negative compile: a `SeamMark` built with `DomAlg`'s arm fails to load,
     and its twin with `SeamAlg`'s arm runs (P3, P1). Mutant: one `Alg` sum
     shared by both marks, Shape B.
  2. Negative compile: with a second arm added to `SeamAlg`, a verifier `case`
     that leaves it out fails to load, and its covering twin runs (P2, P4).
     Mutant: the verifier's dispatch written over the tag as `I64` rather
     than over the sum.
  3. Where a wire form exists, the arm parse returns `unknown` for a tag
     outside the sum and the check refuses it (P5). Mutant: an unknown tag read
     as the default arm. This check waits on the wire form, which has no row
     (question 7).
- **Size:** no new module. E217's SPEC gains about three gate checks and K50's
  record gains one field and a one-arm sum, about 5 lines. This is an
  estimate from the probe heads, `unmeasured`.
- **Rows owed, which this run did not write:**
  - a `records/author-calls.md` row for Q8;
  - a `revisit` of `docs/arcs/parts/crypto-primitives-K50.md` to add
    `CommitAlg`, which answers its question 10;
  - the row's state goes from `designed` to `closed` against `E217` once Q8 is
    answered and this design passes audit;
  - corrections to `.planning/CRYPTO-MODEL.md:353` ("names the configuration")
    and `.planning/REACH-MODEL.md:69` (`alg` held by the asker, not riding a
    reference under `:638`), in the agent tier.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5` (`E217`), `K14`, `K15`,
  `K19`, `K22`, `K27` (`E212`), `K50`, `K65`; [[records/findings]] FD-52,
  FD-112.

Every `E#` named here is already minted.
