---
row: crypto-primitives/K50
arc: crypto-primitives
title: the collision commitment: a 64-byte digest of a published value at 256-bit collision resistance, unkeyed at 24 rounds (`records/author-calls.md:639`), held once per published value in the signed publication record and recorded by witnesses on first sight (`records/findings.md` FD-72, surface 9). `:638` parts it from the name: a name stops a third party substituting content for an existing name, and its full length counts; a collision is built by a publisher before publishing, and only half the length counts, which is the one reason a mark is doubled. It is its own type: a function that needs a publisher bound to one content takes it, and a name never checks in its place. `T9`'s 64 bytes and 256-bit level (`.planning/CRYPTO-TRANSLATION.md:73-142`) sit here, paid per publication. The commitment is touched at publication, at a reader's first taking of the record and by witnesses, and every reference, ask, parcel check and holdings summary handles the name alone. SHA3-512, the published instance at this level, runs at 14.83 cycles per byte on AVX2 (`.planning/ENCRYPTION-MAP.md:343`). The publication record and its witness log are `K42`'s question ⚑ **2026-10-03, `records/author-calls.md:670`:** the commitment runs at a capacity of 512 bits, SHAKE256 read out to 64 bytes. SHA3-512, at a capacity of 1024, is set aside as the instance.
kind: primitive
origin: new
req: 2
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K50: the collision commitment

The full row is `docs/arcs/crypto-primitives-arc.md:848`, with the capacity
ruled at `records/author-calls.md:670` and the function at `:673`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a publisher is bound to one content per published value. The
  binding is a 64-byte commitment, SHAKE256 of the value read out to 64 bytes
  under the use label `g-commit`, held once in the signed publication record. It
  is a type of its own, so no name checks where a commitment is required
  (`records/author-calls.md:638`). A reader that takes a value whole recomputes
  it and holds a witness of the match. A witness records the pairing of name and
  commitment the first time it sees it and refuses any later record that
  re-pairs either half.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]] at
  `docs/arcs/crypto-primitives-arc.md:102-106`, "no entry point takes a
  capacity, a rate, a suffix or a round count", which the roster cell names. It
  reads requirement 5 at `:139` (the 4 KB floor, which decides streaming in §3),
  requirement 7 at `:145` (a stated wire output and a position off the per-hop
  and per-parcel path) and requirement 9 at `:1159` (the four placements in §5).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04 at `7525a33`.

- **Bank:** no bank names a commitment or collision resistance. The three
  `collision` hits in `docs/banks/` are name collisions between modules
  (`docs/banks/module.md:363`, `:431`) and memory-model commitments
  (`docs/banks/memory.md:50`). The concept is four shards in four homes: the
  function (`E206`, `E207`), the length (`E212`), the publication record and
  its log (`K42`), and the signature over the record (`K8`, `K9`). A bank is
  owed, and this run writes one file and does not build it.

### The rulings this row reads

| ruling | what it fixes here | where |
|---|---|---|
| name and collision are two carriers | a name stops third-party substitution at its full length; a publisher's collision counts half; the commitment is 64 B, once per published value, in the signed record, witnessed on first sight; two types; touched at publication, at a reader's first taking and by witnesses; every reference, ask, parcel check and holdings summary handles the name alone | `records/author-calls.md:638` |
| the unkeyed count | 24 rounds carries the commitment | `:639` |
| capacity | 512 bits, SHAKE256 read out to 64 bytes | `:670` |
| the function | exactly SHAKE256, published suffix included, the use label inside the message | `:673` |
| the floor | 4 KB of RAM runs the whole stack | `:628`, read for the commitment at `docs/arcs/parts/crypto-primitives-K4.md:236` |
| gates | every new gate is native, on `E208`'s floor, and a gate needed before `E208` lands waits for it | `records/author-calls.md:546` |
| the sponge's surface | `unreviewed`: E206 waits for a linear record and a kept constructor (L), or ships one-shot entries (N) | `:675` |

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the commitment's bytes: SHAKE256 of `enc(g-commit) \|\| m` read to 64 bytes | `docs/arcs/parts/crypto-primitives-K23.md:164-168` | DESIGNED, `E207` specced | `E206` steps 2 and 3 |
| `g-commit`, tag `0x00`, `L = 512`, no fields; `g-seam-name`, tag `0x01`, `L = 192` | `docs/arcs/parts/crypto-primitives-K23.md:181-182` | DESIGNED | `E206`, `K5` |
| `digest-bits`, the length read from the label | `docs/elements/specs/E207-domain-separator-SPEC.md:102` | SPEC | `E206`'s `digest` |
| the site table's commitment row, `g-commit` at 512 | `docs/arcs/parts/crypto-primitives-K27.md:151` | DESIGNED, `E212` minted | `E212` check 1 |
| a truncated digest's collision resistance is half its length | `docs/arcs/parts/crypto-primitives-K27.md:74`, SP800107:497-498 | published | `K5`, this row |
| the sponge's entries: `start` with a label, `absorb`, `finish`, `squeeze`, `end`, `digest` | `docs/arcs/parts/crypto-primitives-K4.md:243-250` | DESIGNED, `E206` | this row |
| "comparing a recomputed commitment is `K50`'s", the witness placement left here | `docs/arcs/parts/crypto-primitives-K4.md:285` | DESIGNED | this row |
| Shape N: one-shot entries; on a floor target a commitment past what 4 KB leaves after the state has no spelling | `docs/arcs/parts/crypto-primitives-K4.md:206-214` | DESIGNED, option of `:675` | `:675` |
| Shape L: one 200 B state and one piece at a time, so a commitment of any length runs within 4 KB; its three carriers unbuilt | `docs/arcs/parts/crypto-primitives-K4.md:194` | DESIGNED, option of `:675` | `:675` |
| `KATSHAKE256`, 256 byte-aligned entries, as E206's check 1 | `docs/arcs/parts/crypto-primitives-K4.md:293` | DESIGNED | `E206` gate |
| the permutation: public constants only, step 1 of 5 | `lib/crypto/keccak-p.chiral:31`, `:60`; `docs/elements/ledger.md:476` | IMPLEMENTED in part | phase 38 |
| the sponge, the domain module and the gate-judge floor are absent from `lib/` | `lib/crypto/` holds `chacha`, `keccak-p`, `poly1305`; `lib/evidence/` holds no `gate-judge.chiral` | absent | nothing |
| the gate-judge floor: a native judge `.prog` importing `evidence/gate-judge`, built by `judge_build`, reading what a shell front end built | `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md:18-27`, `:44-56`, `:83-85` | SPEC, `E208` minted | every new gate |
| witnessed logs: a witness verifies a checkpoint against what it saw before and refuses a shrink; k of n independent witnesses; a split view caught by comparison | `records/findings.md:2760`, FD-72 surface 9 (AUTLOGW:50, :136; RFC9162:2603) | published | `K42` |
| the publication record and its witness log | `docs/arcs/crypto-primitives-arc.md:848`, "`K42`'s question"; `K42`'s candidates at `:565` | open row | this row |
| the signature over the record | `docs/arcs/crypto-primitives-arc.md:209-210`, `K8` and `K9`; no scheme chosen | open rows | `K42` |
| the mark: a record of `alg`, `digest`, `size`, `chunk`; its digest is the name, 16 B keyed in a domain, 24 B at the seam | `docs/arcs/crypto-primitives-arc.md:206` | open row | `K5` |
| the keyed name's label, absent from `E207` | `docs/arcs/parts/crypto-primitives-K27.md:247`, DEFERRED to `K5` | open | `K5` |
| `alg` names one construction per carrier, the commitment under `K50` | `docs/arcs/crypto-primitives-arc.md:229` | open row | `K28` |
| a module exports every constructor | `records/lenses/gaps.md:383`, GAP-28 | open | every witness here |
| a name reaches a later module in the blob without an import | `records/lenses/problems.md:1574`, PRB-112 | open | every witness here |
| a record with a quantity-1 field stays unrestricted | `records/lenses/problems.md:1588`, PRB-113 | open | `E206` Shape L |
| a concrete index in a signature does not lower; a record field cannot name a concrete data-term index | `records/lenses/gaps.md:397`, GAP-29 | open | Shape B below |

### Probes, 2026-10-04

Six scratch programs in the scratchpad, each resolved with `chirality_blob_file
"lib:prog:<scratch>"` (`bin/chirality-resolve.sh:269`), compiled by
`bin/chirality-bin` and run, then deleted. Each record holds one `Bytes` field.

| # | form | result |
|---|---|---|
| P1 | `Commit` and `SeamName`, two records; `PubRec` holding one of each; `need-commit : (=> Commit I64)` handed the commitment read back out of a `PubRec` | compiles, exit 5 |
| P2 | P1's `need-commit` handed a `SeamName` | `load: seam-name checked against a different data type` |
| P3 | `(data Digest ((u DigestUse)) …)`; `need-commit : (=> (Digest g-commit) I64)` handed `(Digest g-commit)` | loads and does not lower: `call target not lowered: need-commit` |
| P4 | `mk` and `dlen`, each generic in `(0 u DigestUse)`, called at `g-commit` | compiles, exit 5 |
| P5 | P4 with `mk g-seam-name` handed to `dlen g-commit` | `load: type mismatch` |
| P6 | `PubRec` with fields `(Digest g-seam-name)` and `(Digest g-commit)` | `load: data-group: unknown name g-seam-name` |

So two record types keep a name out of a commitment's place today, inside a
record and at a strict site (P1, P2). The label-indexed digest refuses the same
mismatch (P5) and lowers only generic in the label (P4); its strict site does
not lower (P3), and the publication record cannot hold it as a field (P6). P3
and P6 repeat `docs/arcs/parts/crypto-primitives-K27.md:94` and `:98` over
`DigestUse`.

## 3. The delta

The function is settled to the byte (`K23.md:164-168`, `:181`) and its length
is in the site table (`K27.md:151`). What is missing:

1. **No type.** Nothing holds a commitment apart from a name.
   `docs/arcs/parts/crypto-primitives-K4.md:283` keeps output length a function
   of the label, and no row types the unkeyed digest's two uses.
2. **No check.** `K4.md:285` leaves the comparison of a recomputed commitment
   here, and nothing produces evidence that a content matches one.
3. **No first-sight rule.** FD-72 surface 9 gives a witness's checkpoint
   behaviour (`records/findings.md:2760`). Nothing states what a witness keeps
   for a commitment or what it refuses.
4. **The streaming dependency is unstated.** Of the three touch points `:638`
   names, two hash the whole value: the publisher once, and each reader that
   takes it whole. A witness handles 88 B, the 24 B seam name and the 64 B
   commitment, and the value stays outside its reach.

**Is the check owed by a reader at all.** Against a publisher who has built two
contents under one 24 B name, at 2^96 (`K27.md:254`), a parcel check over the
name accepts either content. The record's signature binds the publisher to the
commitment, and only a recompute over the content binds the commitment to the
content. A commitment no reader recomputes guards nothing against the threat
`:638` gives it, so the recompute is the row's mechanism, and `K4.md:285`
already places it here.

**Streaming, under `:675`.** This row needs it. A floor target that publishes
or takes whole a value larger than what 4 KB leaves after the 200 B state must
absorb in pieces. Under option L the commitment runs as `start g-commit`,
`absorb` per piece, `finish`, `squeeze 64`, `end`, and holds one state and one
piece (`K4.md:194`). Under option N it runs as one `digest` over the whole held
value, and on a floor target a value past the RAM left has no commitment, from
the publisher or from any reader (`K4.md:214`). That leaves this row incomplete
on `:628`'s reading that the floor runs the whole stack, the commitment in it
(`K4.md:236`). A witness needs no streaming under either. This row adds no call
of its own to `:675` and is a second consumer behind its option L.

Parcels arrive in any order and a sponge absorbs in order, so a reader on the
floor absorbs from wherever its parcels are kept, in order of offset. Where they
are kept is the transfer's and `K6`'s, and its cost is `unmeasured`.

**Verdict:** a delta.

## 4. The shapes

Two axes. The carrier is this row's to choose. The computation is settled
outside it and is listed so the settling is visible.

### The carrier

#### Shape A: a commitment record of its own, and a match witness

- **Form:** `Commit`, one record over 64 bytes. A `Commit` is made by
  `commit-of` and `commit-end`, which name `g-commit` inside the module so no
  caller passes a label, and by `commit-parse`, which reads 64 bytes off a
  publication record and refuses any other length. `commit-check` recomputes
  over a content and returns a closed sum: `matched` with a `Matched` record
  holding the `Commit`, or `mismatch`. A function that needs a publisher bound
  to one content takes `Matched`. `first-sight` is a pure verdict over what a
  witness's log already holds (below).
- **Costs:** a second type beside `K5`'s name. The tie between the type and
  `g-commit` is held by hand inside two defs, and check 1 of §6 pins it. A
  `Commit` carries no provenance by design, since `commit-parse` must build one
  from wire bytes; the guarantee is `Matched`, whose constructor any importer
  calls until GAP-28 and PRB-112 close.
- **Forbids:** a name where a commitment is required, at load, inside a record
  and at a strict site, today (P1, P2). A `Matched` that no check produced, once
  GAP-28 and PRB-112 close.

#### Shape B: one digest type indexed by its `DigestUse` label

- **Form:** `(Digest u)`. The commitment is `(Digest g-commit)` and the seam
  name `(Digest g-seam-name)`, the length read by `digest-bits` of `u`; the
  unkeyed counterpart of `K27`'s chosen form for keyed output
  (`K27.md:234-241`).
- **Costs:** every strict site, the publication record's own field among them,
  fails to lower or to load today (P3, P6, GAP-29), so the record that `:638`
  names as the commitment's one home cannot hold it until the lowering row
  `K27.md:251` owes lands. It also binds `K5`'s seam name to the same type
  before `K5` is designed, and the keyed name is keyed output under `K36`'s
  index, outside `DigestUse`, so the two names still differ in kind.
- **Forbids:** what Shape A forbids (P5), and a digest whose length and use
  disagree. For the commitment that second forbid is already held: one label
  reaches a `Commit`, from inside the module.

A third form, the commitment as untyped bytes in the record, is ruled out by
`:638`'s two types and is left out of the shapes.

### The computation

- **S1, over the value streamed in order** through `E206`'s Shape L entries. It
  is `:675`'s option L.
- **S2, one `digest` over the whole held value.** It is `:675`'s option N.
- **S3, over `K6`'s tree root.** The root would need 512-bit collision
  resistance at every internal node, which puts 64 B nodes on every parcel's
  inclusion proof, against `:638`'s rule that a parcel check handles the name
  alone; and the 2,048 published answers `:673` keeps as the test of what ships
  would check the top call only. It is excluded by `:638` and `:673`.

S1 against S2 is `:675`'s and the author's. Neither is chosen here.

## 5. The call

- **Chosen: Shape A, on S1 or S2 as `:675` rules.** Shape A builds today and
  holds the one refusal `:638` names, a name where a commitment is required
  (P2). Shape B's added forbid, length and use drifting apart, cannot arise for
  the commitment, since one label reaches a `Commit` and it is named inside the
  module; so Shape A is complete for this carrier, and Shape B would leave the
  publication record without a field to hold it until a lowering row nobody has
  rostered lands (P6). The `K27` reason for its Shape B was a label passed by a
  caller as a value (`K27.md:214-216`), which no entry here takes.

### The first-sight rule

The publication record is `K42`'s, and the log, its cosignatures and the k of n
count are FD-72 surface 9's (`records/findings.md:2760`). This row fixes what a
witness decides for one record. `first-sight` takes the record's seam name and
commitment, the commitment the log holds under that name if any, and the name
it holds under that commitment if any, and returns one of three:

| log holds | verdict |
|---|---|
| neither | `recorded`: append the pair |
| this exact pair | `seen`: consistent, nothing appended |
| the name with another commitment, or the commitment with another name | `refused`, carrying both records |

Both directions are refused because a seam name and a commitment are each a
function of one content (`K23.md:166-168`, `:182`), so a true pairing is one to
one. A name re-paired is two contents under one name, or a commitment that is
of no content the name addresses. A commitment re-paired is a name that is no
function of its content. Each refusal holds two signed records, which is the
evidence a monitor carries (RFC9162:2603 at `records/findings.md:2760`); who
receives it is `K42`'s. The comparison is over public bytes, so it needs no
constant-time form and `K54` stays unread here.

### Requirement 9's four placements

| placement | the commitment |
|---|---|
| type indices | none. Its length is `digest-bits g-commit`, a constant, and the label is fixed inside the module |
| grades in and out | public in, public out |
| witness | `Matched`, the recompute's result; forgeable by construction until GAP-28 and PRB-112 close |
| effects | none. `commit-of`, `commit-check` and `first-sight` are total and pure; the log's storage is `K42`'s |

### Cost, stated

Per publication: one SHAKE256 pass, `ceil((4 + |m| + 1) / 136)` calls of
Keccak-p[1600, 24], the 4 B being `enc(g-commit) = 00 02 02 00`, and the 64 B
read in the same call's rate. On the wire: 64 B per publication record and none
per reference (`:638`). Per witness: 88 B per value in its log before `K42`'s
own overhead. Per reader: one pass per value taken whole. All derived from the
lengths, all `unmeasured` here; `.planning/ENCRYPTION-MAP.md:343`'s 14.83
cycles per byte is SHA3-512 at rate 72, the instance `:670` set aside.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The function, capacity, suffix and label | RESOLVED | `records/author-calls.md:670`, `:673`; bytes at `K23.md:164-168`, `:181` |
| 2 | The carrier | RESOLVED | Shape A, above; P1 to P6 |
| 3 | Whether a reader recomputes | RESOLVED | `:638`'s threat and `K4.md:285`; a reader taking a value whole recomputes, and a partial taking checks the name alone (`:638`) |
| 4 | What a witness records and refuses | RESOLVED | the first-sight rule above, from FD-72 surface 9 and the one-to-one pairing at `K23.md:166-168`, `:182` |
| 5 | Streaming | DEFERRED, `records/author-calls.md:675` | this row needs it; under option N a floor target commits only to what it holds whole |
| 6 | The record's layout, the log, the cosignatures, k of n, where a refusal goes | DEFERRED, `K42` | `docs/arcs/crypto-primitives-arc.md:565`, `:848` |
| 7 | **Whether a value named only by a keyed 16 B name inside a domain carries a commitment** | NEEDS-AUTHOR | below |
| 8 | The signature over the record | DEFERRED, `K8`, `K9` | `docs/arcs/crypto-primitives-arc.md:209-210`; no scheme is chosen and this row chooses none |
| 9 | The seam name's type, which `first-sight` and check 3 read | DEFERRED, `K5` | `docs/arcs/crypto-primitives-arc.md:206`; the keyed name's label also waits there (`K27.md:247`) |
| 10 | The commitment's arm in `alg` | DEFERRED, `K28` | `docs/arcs/crypto-primitives-arc.md:229` |
| 11 | The position class | DEFERRED, `K33` | `docs/arcs/crypto-primitives-arc.md:234`. Publisher, reader and witness each touch it per value; no per-hop or per-parcel entry reaches it (`:638`) |
| 12 | A kept constructor for `Matched` | limit, GAP-28 and PRB-112 | the refusal holds for every `Matched` made through `commit-check` |

**Question 7, in plain words.** `:638` applies its half-length rule to a
publisher building a collision. Inside a domain any member holding the domain's
key computes names, so a member can build two contents under one 16 B name at
about 2^64. Witnesses outside the domain cannot compute that name, so the
commitment as ruled, keyed on the seam name, covers seam-named values only.
**Options.** (a) Only a value that carries a seam name carries a commitment, and
a domain accepts a member's collision on its keyed name at 2^64. (b) A value
published inside a domain carries a commitment too, in the domain's own
publication record, witnessed by the domain's members and keyed on the keyed
name. **The session's lean,** for the author: (b), since `:638` sizes collision
by who can build one, and a key holder can. It rests on whether members of one
domain are publishers to each other, which no ruling states. A longer keyed name
falls outside `:638`'s 16 B and is left out. `status: blocked`.

## 6. The mint packet

- **Elements:** one. The type, the check and the first-sight rule constrain each
  other: `first-sight` reads `Commit`, and `Matched` holds one.
- **Band:** `UNASSIGNED`. The arc reserves none, so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The collision commitment: SHAKE256 of the g-commit label and the published value, read to 64 bytes, typed apart from every name, checked by recompute, and recorded once per name by a witness.** Commit is its own record, made only by entries that name g-commit inside the module or by a parse of exactly 64 bytes off the signed publication record; a name handed where a commitment is required fails to load. commit-check recomputes over a content and returns a Matched witness, which a function needing a publisher bound to one content takes. A witness records a name and commitment on first sight and refuses a record that re-pairs either half, both being functions of one content. Streams under records/author-calls.md:675 option L, one-shot under N. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2; SP 800-107 §5.1; C2SP tlog-witness (AUTLOGW) | SH |`
- **Ledger row:**
  `| E<NN> | commit | design | the collision commitment: Commit typed apart from the name, commit-of and the streamed entries over g-commit, commit-parse at 64 bytes, commit-check to a Matched witness, and the first-sight verdict | E206, E207, E212, E208 | SH |`
- **The gate,** one native judge on `E208`'s floor (`records/author-calls.md:546`),
  a `.prog` importing `evidence/gate-judge` and built through `judge_build`
  (`E208` SPEC `:44-56`, `:74-85`), its fixtures and negative compiles built by
  the front end and observed by the judge. Each check names its mutant.
  1. `commit-of m` equals `E206`'s unlabelled SHAKE256 over `00 02 02 00 || m`
     read to 64 bytes, for every `KATSHAKE256` message. Mutants: the label
     omitted; `g-seam-name`'s bytes in its place.
  2. Every output is 64 bytes, equal to `digest-bits g-commit` over 8. Mutant: a
     32-byte read.
  3. Negative compile: a seam name handed where `Commit` is required fails to
     load, P2's form, and its twin over a `Commit` runs, P1's. Mutant: one type
     for both carriers, under which the negative row compiles.
  4. `commit-check`: the content matches; one flipped byte, a dropped last byte
     and a `Commit` altered only in its last byte each give `mismatch`. Mutant:
     a compare of the first 24 bytes, which the last case convicts.
  5. `commit-parse` takes 64 bytes and refuses 63 and 65. Mutant: the length
     check dropped.
  6. Under option L, the value absorbed split at every parcel boundary of a
     fixed fixture equals the one-shot `commit-of`. Mutant: each piece padded on
     its own. Under option N the row has no surface.
  7. `first-sight` over the four cases of the table: new, same pair, name
     re-paired, commitment re-paired. Mutants: a log keyed on the name alone,
     which the fourth case convicts; keyed on the commitment alone, which the
     third convicts; last writer wins, which the third convicts.
  8. Negative compile: an entry handed a label, a capacity, a rate, a suffix or
     a round count fails to elaborate (requirement 2). Mutant: `commit-of`
     exported taking a `DigestUse`.
- **Waits on:** `:675` for the entries check 6 reads and for a floor target to
  commit past its RAM; `E206`, `E207` and `E208` built; `K5`'s design for the
  seam name's type in checks 3 and 7; `K42` for where the record and log live;
  GAP-28 and PRB-112 for `Matched`'s kept constructor.
- **Size:** two new files and one line. `lib/crypto/commit.chiral`, about 70
  lines: three records and one sum of 15, `commit-of`, `commit-start` and
  `commit-end` of 15, `commit-parse` of 8, `commit-check` of 12, `first-sight`
  of 15, scaled from `E207`'s 100 lines over its encoders
  (`K23.md:288-291`). The judge, about 120 to 150 lines, and five fixtures of
  about 20 lines, on `K27`'s gate of 120 and 60 (`K27.md:284-286`) and `K18`'s
  100 to 150 (`docs/arcs/parts/crypto-primitives-K18.md:341`). One `run_phase`
  line, its number the suite owner's. All `unmeasured`.
- **Rows this run would add, and did not:**
  - `records/author-calls.md`: question 7, appended at the end;
  - the arc's `K50` cell, `req` widened from 2 to 2, 5, 7 and 9, on §1;
  - a bank for the commitment and collision resistance;
  - a condition on `K42`'s design: the record carries the 64 B commitment beside
    the seam name, and the log answers a lookup by name and by commitment.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K4` (`E206`), `K5`, `K6`,
  `K8`, `K9`, `K23` (`E207`), `K27` (`E212`), `K28`, `K33`, `K42`; `E208`;
  [[translations/keccak-sponge]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
