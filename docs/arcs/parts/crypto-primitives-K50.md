---
row: crypto-primitives/K50
arc: crypto-primitives
title: the collision commitment: a 64-byte digest of a published value at 256-bit collision resistance, unkeyed at 24 rounds (`records/author-calls.md:639`), held once per published value in the signed publication record and recorded by witnesses on first sight (`records/findings.md` FD-72, surface 9). `:638` parts it from the name: a name stops a third party substituting content for an existing name, and its full length counts; a collision is built by a publisher before publishing, and only half the length counts, which is the one reason a mark is doubled. It is its own type: a function that needs a publisher bound to one content takes it, and a name never checks in its place. `T9`'s 64 bytes and 256-bit level (`.planning/CRYPTO-TRANSLATION.md:73-142`) sit here, paid per publication. The commitment is touched at publication, at a reader's first taking of the record and by witnesses, and every reference, ask, parcel check and holdings summary handles the name alone. SHA3-512, the published instance at this level, runs at 14.83 cycles per byte on AVX2 (`.planning/ENCRYPTION-MAP.md:343`). The publication record and its witness log are `K42`'s question ⚑ **2026-10-03, `records/author-calls.md:670`:** the commitment runs at a capacity of 512 bits, SHAKE256 read out to 64 bytes. SHA3-512, at a capacity of 1024, is set aside as the instance. ⚑ **2026-11-23, CP-105 (§7.3):** "256-bit collision resistance" is a bound under one assumption, that Keccak-p[1600, 24] behaves as a random permutation; two values with one commitment exist.
kind: primitive
origin: new
req: 2
status: audited
updated: 2026-11-23
---

# crypto-primitives/K50: the collision commitment

The full row is `docs/arcs/crypto-primitives-arc.md:848`, with the capacity
ruled at `records/author-calls.md:670` and the function at `:673`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a publisher is bound to one content per published value. The ⚑ *CP-105: bound under the assumption of §7.3; the refusals at a witness and a reader are by construction*
  binding is a 64-byte commitment, SHAKE256 of the value read out to 64 bytes
  under the use label `g-commit`, held once in the signed publication record. It
  is a type of its own, so no name checks where a commitment is required
  (`records/author-calls.md:638`). A reader that takes a value whole recomputes
  it and holds a witness of the match. A witness records the pairing of name and
  commitment the first time it sees it and refuses any later record that
  re-pairs either half. ⚑ *DESIGN audit 2026-11-23 (§8.2): the commitment half within one `alg` and one `chunk`*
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
| the sponge's surface | `unreviewed`: E206 waits for a linear record and a kept constructor (L), or ships one-shot entries (N) | `:675` | ⚑ *CP-105: `ruled` 2026-10-06, option L; no one-shot interim ships*

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the commitment's bytes: SHAKE256 of `enc(g-commit) \|\| m` read to 64 bytes | `docs/arcs/parts/crypto-primitives-K23.md:164-168` | DESIGNED, `E207` specced | `E206` steps 2 and 3 |
| `g-commit`, tag `0x00`, `L = 512`, no fields; `g-seam-name`, tag `0x01`, `L = 192` | `docs/arcs/parts/crypto-primitives-K23.md:181-182` | DESIGNED | `E206`, `K5` |
| `digest-bits`, the length read from the label | `docs/elements/specs/E207-domain-separator-SPEC.md:102` | SPEC | `E206`'s `digest` |
| the site table's commitment row, `g-commit` at 512 | `docs/arcs/parts/crypto-primitives-K27.md:151` | DESIGNED, `E212` minted | `E212` check 1 |
| a truncated digest's collision resistance is half its length | `docs/arcs/parts/crypto-primitives-K27.md:74`, SP800107:497-498 | published | `K5`, this row |
| the sponge's entries: `start` with a label, `absorb`, `finish`, `squeeze`, `end`, `digest` | `docs/arcs/parts/crypto-primitives-K4.md:243-250` | DESIGNED, `E206` | this row | ⚑ *CP-105: read `initialize` for `start` and `pad-tail` for `finish` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:346`); `end` waits on `records/author-calls.md:831`*
| "comparing a recomputed commitment is `K50`'s", the witness placement left here | `docs/arcs/parts/crypto-primitives-K4.md:285` | DESIGNED | this row |
| Shape N: one-shot entries; on a floor target a commitment past what 4 KB leaves after the state has no spelling | `docs/arcs/parts/crypto-primitives-K4.md:206-214` | DESIGNED, option of `:675` | `:675` | ⚑ *CP-105: struck by `:675`'s ruling of option L*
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
| a module exports every constructor | `records/lenses/gaps.md:383`, GAP-28 | open | every witness here | ⚑ *CP-105: carried by `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`)*
| a name reaches a later module in the blob without an import | `records/lenses/problems.md:1574`, PRB-112 | open | every witness here | ⚑ *CP-105: carried by `enforcement/N53`, minted `E331` (`docs/arcs/enforcement-arc.md:607`)*
| a record with a quantity-1 field stays unrestricted | `records/lenses/problems.md:1588`, PRB-113 | open | `E206` Shape L | ⚑ *CP-105: closed by `E242`, built (`docs/elements/ledger.md:495`)*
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

**Streaming, under `:675`.** This row needs it. A floor target that publishes ⚑ *CP-105: `:675` is ruled, option L, so the commitment streams (S1) on every target*
or takes whole a value larger than what 4 KB leaves after the 200 B state must
absorb in pieces. Under option L the commitment runs as `start g-commit`,
`absorb` per piece, `finish`, `squeeze 64`, `end`, and holds one state and one ⚑ *CP-105: read `initialize` and `pad-tail`; `squeeze` is bounded to `L(u)`, 64 B here (`docs/elements/specs/E206-keccak-sponge-SPEC.md:358`)*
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
  calls until GAP-28 and PRB-112 close. ⚑ *CP-105: until `enforcement/N54` and `N53` land*
- **Forbids:** a name where a commitment is required, at load, inside a record
  and at a strict site, today (P1, P2). A `Matched` that no check produced, once ⚑ *CP-105: the second forbid lands with `N54` and `N53`*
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

S1 against S2 is `:675`'s and the author's. Neither is chosen here. ⚑ *CP-105: S1, by `:675`'s ruling of option L*

## 5. The call

- **Chosen: Shape A, on S1 or S2 as `:675` rules.** Shape A builds today and ⚑ *CP-105: on S1*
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
| this exact pair | `seen`: consistent, nothing appended | ⚑ *§8.2: whether the log keeps a second signer's record of the same pair is `K42`'s*
| the name with another commitment, or the commitment with another name | `refused`, carrying both records | ⚑ *§8.2: the commitment with another name under the same `alg` and `chunk`; under another `chunk` or `alg` it is a second name of one content, `recorded`*

Both directions are refused because a seam name and a commitment are each a
function of one content (`K23.md:166-168`, `:182`), so a true pairing is one to
one. A name re-paired is two contents under one name, or a commitment that is ⚑ *CP-105: "one to one" holds only where no collision is found. Read: one content gives one pair. A name re-paired proves two contents under one seam name, a refusal by construction; a commitment re-paired is a record that lies or two contents under one commitment, the case §7.3's bound covers*
of no content the name addresses. A commitment re-paired is a name that is no
function of its content. Each refusal holds two signed records, which is the ⚑ *§8.2: a name is a function of its content and of the mark's `alg` and `chunk` (`docs/arcs/crypto-primitives-arc.md:206`), so the commitment direction holds within one of each*
evidence a monitor carries (RFC9162:2603 at `records/findings.md:2760`); who
receives it is `K42`'s. The comparison is over public bytes, so it needs no
constant-time form and `K54` stays unread here. ⚑ *CP-105: holds at the seam; an in-domain commitment over a secret value is a `K54` site, and one full-width compare serves both (§7.6)*

### Requirement 9's four placements

| placement | the commitment |
|---|---|
| type indices | none. Its length is `digest-bits g-commit`, a constant, and the label is fixed inside the module |
| grades in and out | public in, public out | ⚑ *CP-105: the value's grade: public at the seam, the value's own inside a domain, held by type by regime until the grade carrier lands (§7.5)*
| witness | `Matched`, the recompute's result; forgeable by construction until GAP-28 and PRB-112 close | ⚑ *CP-105: until `enforcement/N54` and `N53`*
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
| 5 | Streaming | DEFERRED, `records/author-calls.md:675` | this row needs it; under option N a floor target commits only to what it holds whole | ⚑ *CP-105: RESOLVED, `records/author-calls.md:675` ruled option L*
| 6 | The record's layout, the log, the cosignatures, k of n, where a refusal goes | DEFERRED, `K42` | `docs/arcs/crypto-primitives-arc.md:565`, `:848` |
| 7 | **Whether a value named only by a keyed 16 B name inside a domain carries a commitment** | NEEDS-AUTHOR | below | ⚑ *CP-105: RESOLVED, `records/author-calls.md:685` dissolved to (b), `docs/decisions/decision-domain-commitment.md`; what it leaves here is §7.5*
| 8 | The signature over the record | DEFERRED, `K8`, `K9` | `docs/arcs/crypto-primitives-arc.md:209-210`; no scheme is chosen and this row chooses none |
| 9 | The seam name's type, which `first-sight` and check 3 read | DEFERRED, `K5` | `docs/arcs/crypto-primitives-arc.md:206`; the keyed name's label also waits there (`K27.md:247`) | ⚑ *CP-105: RESOLVED: `E217`'s `SeamName` at the seam, `E244`'s `(DuplexOut i x-name)` inside a domain (§7.5)*
| 10 | The commitment's arm in `alg` | DEFERRED, `K28` | `docs/arcs/crypto-primitives-arc.md:229` | ⚑ *CP-105: `K28` question 2 answers it as `CommitAlg`, one arm `shake256-n64` (`docs/arcs/parts/crypto-primitives-K28.md:217`); `K28` is `status: blocked`, and writing the field here is a revisit with `K28` as trigger*
| 11 | The position class | DEFERRED, `K33` | `docs/arcs/crypto-primitives-arc.md:234`. Publisher, reader and witness each touch it per value; no per-hop or per-parcel entry reaches it (`:638`) |
| 12 | A kept constructor for `Matched` | limit, GAP-28 and PRB-112 | the refusal holds for every `Matched` made through `commit-check` | ⚑ *CP-105: `enforcement/N54` and `N53`, the same waits as `E206` step 1*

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
falls outside `:638`'s 16 B and is left out. `status: blocked`. ⚑ *CP-105: lifted; `:685` dissolved to (b); `status: draft`*

## 6. The mint packet

- **Elements:** one. The type, the check and the first-sight rule constrain each
  other: `first-sight` reads `Commit`, and `Matched` holds one.
- **Band:** `UNASSIGNED`. The arc reserves none, so the mint takes the next free
  number tree-wide.
- **Catalog row:** ⚑ *DESIGN audit 2026-11-23: §7.8's row with the audit's fixes (§8.5), alone on its line so `tools/pack/pack.py:1386-1387` reads it; the 2026-10-04 row is in git*
  `| E<NN> | **The collision commitment: SHAKE256 of the g-commit label and a published value, read to 64 bytes, typed apart from every name and by regime, checked by recompute, and recorded once per name by a witness.** Commit is its own record at the seam and DomCommit i inside a domain, indexed as the keyed name is; each is made only by entries that name g-commit inside the module, streamed or one-shot, or by a parse of exactly 64 bytes, and a name or the other regime's commitment handed where one is required fails to load. Two values with one commitment exist, and finding them costs about 2^256 tries if Keccak-p[1600, 24] behaves as a random permutation (FIPS 202 Table 4). commit-check recomputes over a value, compares all 64 bytes, and returns a Matched witness, which a function needing a publisher bound to one content takes. A witness log refuses a record pairing a name it holds with another commitment, or a commitment it holds with another name under the same alg and chunk. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2 and Table 4; SP 800-107 §5.1; C2SP tlog-witness (AUTLOGW) | SH |`
- **Ledger row:** ⚑ *DESIGN audit 2026-11-23: §7.8's row with the audit's fixes (§8.5)*
  `| E<NN> | commit | design | the collision commitment: Commit and DomCommit i typed apart from the names and from each other, commit-of and the streamed entries over g-commit, the parses at 64 bytes, commit-check to a Matched witness by a full-width compare, and the first-sight verdict at the seam and in a domain, its commitment direction within one alg and chunk | E206, E207, E212, E208, E217, E244, E385 | SH |`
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
     its own. Under option N the row has no surface. ⚑ *CP-105: `:675` ruled option L, so the row runs*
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
  GAP-28 and PRB-112 for `Matched`'s kept constructor. ⚑ *CP-105: the waits are restated at §7.8*
- **Size:** two new files and one line. `lib/crypto/commit.chiral`, about 70
  lines: three records and one sum of 15, `commit-of`, `commit-start` and
  `commit-end` of 15, `commit-parse` of 8, `commit-check` of 12, `first-sight`
  of 15, scaled from `E207`'s 100 lines over its encoders
  (`K23.md:288-291`). The judge, about 120 to 150 lines, and five fixtures of
  about 20 lines, on `K27`'s gate of 120 and 60 (`K27.md:284-286`) and `K18`'s
  100 to 150 (`docs/arcs/parts/crypto-primitives-K18.md:341`). One `run_phase`
  line, its number the suite owner's. All `unmeasured`.
- **Rows this run would add, and did not:**
  - `records/author-calls.md`: question 7, appended at the end; ⚑ *CP-105: written as `records/author-calls.md:685`, dissolved 2026-10-14*
  - the arc's `K50` cell, `req` widened from 2 to 2, 5, 7 and 9, on §1;
  - a bank for the commitment and collision resistance;
  - a condition on `K42`'s design: the record carries the 64 B commitment beside
    the seam name, and the log answers a lookup by name and by commitment.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K4` (`E206`), `K5`, `K6`,
  `K8`, `K9`, `K23` (`E207`), `K27` (`E212`), `K28`, `K33`, `K42`; `E208`;
  [[translations/keccak-sponge]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.

## 7. Revisit, 2026-11-23: against the `E206` SPEC (CP-105)

The trigger is `docs/elements/specs/E206-keccak-sponge-SPEC.md`, `status:
audited` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:6`), re-audited PASS
after 17 fixes (`docs/elements/specs/E206-keccak-sponge-SPEC.md:784-791`). It
did not exist when this design was written. It fixes the surface this row
calls: `initialize`, `absorb`, `pad-tail`, `squeeze`, `end` and `digest`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:346`); `digest` takes a
`DigestUse` and returns `digest-bits` over 8 bytes, 64 B at `g-commit`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:357`); the product `squeeze`
is bounded to `L(u)` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:358`);
and the unlabelled root has two importers, the sponge module and `E206`'s
fixture roots (`docs/elements/specs/E206-keccak-sponge-SPEC.md:272-277`).
Verdict **AMEND**, record CP-105. Shape A, the first-sight rule and the one
element stand. Lines 1 to 355 keep their numbers; each correction there is a ⚑
inside its line.

### 7.1 What blocked it, and each row today

`status: blocked` rested on question 7 alone (`:274`, `:293`). The rows this
design named as open:

| row | the fork | today |
|---|---|---|
| `records/author-calls.md:685` | question 7: does a value named only by a keyed 16 B name carry a commitment | `dissolved` 2026-10-14 to option (b) by `docs/decisions/decision-domain-commitment.md` (`status: settled`, `docs/decisions/decision-domain-commitment.md:5`); its adversarial check held; the author keeps a veto |
| `records/author-calls.md:675` | the sponge's surface, option L or N, which question 5 and S1 against S2 waited on | `ruled` 2026-10-06, option L: the sponge waits for its linear record with a kept constructor, and no one-shot interim ships |
| `records/author-calls.md:825` | what "collision impossible" is held to | `unreviewed`. It bears on this row's claim wording (§7.3) and blocks nothing under options (a) and (b) | ⚑ *`ruled` 2026-11-23, option (a); §7.3 reads under it*
| `records/author-calls.md:831` | which of the sponge and the duplex keeps the name `end` | `unreviewed`. `digest` and the product `end` wait on it (`docs/elements/specs/E206-keccak-sponge-SPEC.md:686-688`), so this row's build waits through them; the design does not |

Nothing open blocks the design. It reads `status: draft` until a DESIGN audit,
by `.claude/skills/element-design/SKILL.md:170`. Option (c) of
`records/author-calls.md:825` would replace SHAKE256, which `:670` and `:673`
rule; were it taken, this design re-runs from §4. ⚑ *the ruling took (a), so this clause lapses*

### 7.2 The label and its length

`g-commit` is an arm of `E207`'s `DigestUse`
(`docs/elements/specs/E207-domain-separator-SPEC.md:96`), tag 0 among 0, 1, 5
and 6 (`docs/elements/specs/E207-domain-separator-SPEC.md:108`), encoded `00 02
02 00` (`docs/elements/specs/E207-domain-separator-SPEC.md:56`), with
`digest-bits g-commit` at 512
(`docs/elements/specs/E207-domain-separator-SPEC.md:102-103`). `E212`'s site
table reads `g-commit` at 512 on `records/author-calls.md:638`
(`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:126`).
The 512 bits are `:638`'s commitment "of the full 64 bytes", read out of
SHAKE256 by `:670`. `:639` fixes the round count at 24 and no length. No arm is
owed. The in-domain commitment of §7.5 uses the same arm. ⚑ *DESIGN audit: by `docs/arcs/parts/crypto-primitives-K23.md:196`'s configuration rule, §8.4; `E207` owes nothing*

### 7.3 What "collision" is held to

`records/findings.md:7002` (FD-253) and `records/author-calls.md:825` give
three kinds of statement. This row makes one of each.

| kind | the fact | the claim here |
|---|---|---|
| a fact | two values with one commitment exist: the input is unbounded and the output 64 B (FD-253 §2, SHA3JASMIN:1371) | stated. No line here claims their absence |
| a bound under one named assumption | finding two values with one commitment costs about 2^256 if Keccak-p[1600, 24] behaves as a random permutation. FIPS202:32 gives SHAKE256 a collision strength of min(d/2, 256), 256 at d = 512 (FD-253 §2); the sponge's bound is the probability of an inner collision (`docs/translations/keccak-sponge.md:206`, SPONGEFUNCS Theorem 9); the machine-checked theorem covers the sponge with capacity term σ²/2^(c−2) in a model where the permutation is truly random, and gives SHAKE no detailed corollary (SHA3JASMIN:1181, :1356-1358, in FD-253) | "256-bit collision resistance" at `:4` and in the arc's cell is this bound, under this assumption |
| by construction, per log and per reader | a witness holding a record refuses a second commitment under its name and a second name under its commitment (§5's table); `commit-check` refuses a value whose recompute differs. A witness that has not seen the first record detects nothing (GHSHA1DC:157-158, FD-253 §3) | refusal in each log and at each reader; nothing across logs that never compared |

The bound row is what binds a publisher. A publisher holding two values with
one seam name and one commitment passes every `first-sight` and every
`commit-check`, and that pair is a collision in the commitment. Two values
under one seam name with two commitments are refused by construction at any
witness holding the first.

⚑ *DESIGN audit 2026-11-23:* `records/author-calls.md:825` is `ruled` (a). The claim, each part stated as what it is:

- **Facts.** Two values with one commitment exist. That Keccak-p[1600, 24] never
  maps two states to one is `E249`'s fact about the permutation and claims nothing
  about this hash. **A bound.** Finding two values with one commitment costs about 2^256 tries under the random-permutation assumption.
- **By construction, within one log.** A witness log that holds a name's first
  record refuses a second commitment under that name, and a second name under a held commitment at the same `alg` and `chunk` (§8.2).
- **Of the two rows the ruling adds,** this design carries the compare-on-insert law
  at the witness log, in its form for a log that holds commitments and no content. The law over a store
  that holds content is `shrednet/SN17`'s (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:385`), and the census gate over closed sets is left to another row (§8.1).

§6's catalog row at `:302` states the bound with its assumption and the refusal as a
refusal, as (a) words each.

### 7.4 What it exports, who consumes it, and the width

**Exports.** `Commit` and `(DomCommit i)` (§7.5); `commit-of` and
`dom-commit-of`, one-shot; `commit-start`, `commit-absorb`, and two ends,
`commit-end` and `dom-commit-end`, over one streamed state; `commit-parse` and
`dom-commit-parse`; `commit-bytes` and `dom-commit-bytes`, the one reader of
each; `commit-check` and `dom-commit-check` to `Matched` and `(DomMatched i)`;
`first-sight` and `dom-first-sight` with the verdicts `recorded`, `seen` and
`refused`.

**Consumers,** by grep for `K50` across `docs/` and `records/`:

| consumer | what it reads | state |
|---|---|---|
| `crypto-primitives/K42`, the publication record and log | `Commit` at 64 B beside the seam name; `first-sight` deciding each record; a lookup by name and by commitment (`docs/arcs/parts/crypto-primitives-K42.md:78-80`, `:248`, `:260-261`) | `status: blocked` |
| `crypto-primitives/K65`, code trusted by its digest | the `Commit` of a binary (`docs/arcs/parts/crypto-primitives-K65.md:228`, `:267`) | `status: blocked` |
| `crypto-primitives/K28`, the `alg` field | `CommitAlg` as a field of this row's record (`docs/arcs/parts/crypto-primitives-K28.md:217`) | `status: blocked` |
| `E217`, row 2 | `seam-name-of m` is no prefix of `commit-of m` (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:231-235`) | SPEC `audited`; the row waits on this one |
| `shrednet/SN33` | the published value's commitment at the secure upgrade (`docs/arcs/shrednet-arc.md:201`) | open row |
| `docs/decisions/decision-domain-commitment.md` | the in-domain commitment (§7.5) | settled |

`docs/arcs/key-custody-arc.md` names no `K50`.

**The width.** `docs/arcs/parts/crypto-primitives-K35.md` §10
(`docs/arcs/parts/crypto-primitives-K35.md:783-947`), under a bounded re-audit
now and pending until it returns, carries a 32 B parent in a record whose
constructor its module keeps, built by one parse and by `derive`
(`docs/arcs/parts/crypto-primitives-K35.md:823-843`). `Commit` already has that
form at 64 B: `(data Commit () (commit (cb Bytes)))`, unindexed because one
width serves it, built by `commit-of` and `commit-end` over a 64 B read and by
`commit-parse` after its length compare. It is the width carrier, so no
`Bytes64` is owed; a second record would hold the same 64 bytes twice.
`(DomCommit i)` is the same at its regime. From the same answer this row needs
three things: `enforcement/N54` keeping `commit`, `dom-commit`, `matched` and
`dom-matched`, as `b32` is kept
(`docs/arcs/parts/crypto-primitives-K35.md:827`); the parse as the one entry
from `Bytes`, in `E217`'s sibling form, `none` at any length but 64 and `some`
at 64 (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:257`); and a
builders row in the gate, as K35's row d
(`docs/arcs/parts/crypto-primitives-K35.md:881-885`), which is check 9 below.
If the re-audit moves K35's form, to the indexed twin of its probe 3 for
instance (`docs/arcs/parts/crypto-primitives-K35.md:814`), this row follows it
at 64.

### 7.5 The in-domain commitment, under `records/author-calls.md:685`

`docs/decisions/decision-domain-commitment.md:154-158` gives a value one member
publishes to another a commitment in the domain's own record, indexed by its
keyed name and recorded by every member on first sight. It leaves this row the
construction and grade over a secret value
(`docs/decisions/decision-domain-commitment.md:207-210`) and the index type
(`docs/decisions/decision-domain-commitment.md:211-212`). Each has an answer
from the rulings.

- **Construction: unkeyed, under `g-commit`.** A key every member holds buys
  no collision resistance against a member ⚑ *read: adds nothing against a member, who computes a keyed function as freely as an unkeyed one, so the generic bound is the capacity's either way*. `:639` gives one keyed mode, the
  12-round duplex, and puts the unkeyed commitment at 24 rounds. The duplex's
  keyed capacity of 256 (`records/author-calls.md:670`, standing for the
  author's veto) bounds a generic collision near 2^128
  (`docs/translations/keccak-sponge.md:209-210`), below `:638`'s 2^256. A keyed
  24-round construction would be a third, which `:639`'s "small counts
  constructions" refuses.
- **Grade: the value's.** An unkeyed commitment over a secret value lets its
  reader confirm a guess (`docs/decisions/decision-domain-commitment.md:208-209`).
  The commitment carries the grade of the value it is computed over. The grade
  carrier is unbuilt (`docs/arcs/crypto-primitives-arc.md:1186-1189`).
- **Type: by regime, as the name is.** A keyed name handed where a seam name
  is required fails to load (`docs/elements/catalog.md:666`). The commitment
  takes the same rule: `Commit` at the seam, `(DomCommit i)` inside a domain,
  `i` the domain key's term as on the keyed name `(DuplexOut i x-name)`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:179`,
  `:705-711`). A `(DomCommit i)` handed where `Commit` is required fails to
  load, so a commitment over a domain's secret value cannot reach the seam's
  record, and two domains' commitments do not mix. This holds the grade by
  placement until the carrier lands. ⚑ *DESIGN audit, probe 3 (§8.3): as a value only. Its bytes, read by `dom-commit-bytes` or taken from the opened record before the parse, rebuild a `Commit` through `commit-parse`; only the grade carrier refuses that, and until it lands that is a named limit* Sealing the in-domain record at rest and
  on the wire is `K42`'s. ⚑ *a load-bearing condition on `K42`, since nothing else keeps the digest from a guesser (§8.3)* `dom-commit-of` and `dom-commit-end` take the
  value's `(DuplexOut i x-name)` and return `(DomCommit i)`, so the index comes
  from the value's own name and no caller states one. Every in-domain entry is
  generic in `i`, the form probe 4 of 2026-10-04 lowered (`:101`); a strict site at a concrete
  index stays GAP-29's (`:88`).
- **The names first-sight compares.** At the seam, `E217`'s `SeamName`
  through `seam-name-bytes`
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:158`); inside a
  domain, `(DuplexOut i x-name)` through `E244`'s `duplex-out-eq`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:745`).
  `first-sight` and `dom-first-sight` share one verdict body over the two
  equalities. Question 9 resolves to these two types.
- **The census.** `dom-first-sight`'s domain holds an indexed type, so the
  module's extent names one under `E214`'s census
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-267`)
  and the module states a guarantee line for it at the SPEC.

### 7.6 The compare

`crypto-primitives/K54`'s row makes each site that compares or selects on a
secret a named limit until it lands (`docs/arcs/crypto-primitives-arc.md:1205`).
A seam commitment is over a published value, so its compare is no such site.
An in-domain commitment over a secret value is one. One compare serves both: it
reads all 64 bytes and folds their differences with no branch on a byte's
value. On the match path an early exit reads all 64 too, so the form costs
nothing there. **Claimed:** that source form. **Not claimed:** the emitted
code, which waits on `K54` for the in-domain case, as `E206`'s `derive` does
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:609`).

**A truncated compare.** A compare of the first t bytes binds a value at about
2^(4t) under §7.3's assumption, half the length (SP800107:497-498 at
`docs/arcs/parts/crypto-primitives-K27.md:74`). At t = 24 that is 2^96, the
seam name's own figure (`records/author-calls.md:638`), so the commitment would
add nothing over the name and `:638`'s separation would be void. Check 4's last
case convicts a 24-byte compare, and a 63-byte one by the same case.

### 7.7 The position

A verifier holds a published value and its record, bytes a stranger served.
This row parses one field of them: `commit-parse` reads exactly 64 bytes, and
`dom-commit-parse` the same with the keyed name for its index. `commit-check`
hashes the value as an opaque byte string and parses none of it. The record's
frame, its seam name at 24 B and the signer's name are `K42`'s reader
(`docs/arcs/parts/crypto-primitives-K42.md:246-256`, blocked) and `E217`'s
parse; the signature is `K8`'s and `K9`'s; the value's content is its
consumer's. The sweep of `docs/banks/attack-position.md` Shard 4
(`docs/banks/attack-position.md:326-354`, `:463-470`, `:560-569`) for the field:

| class | CWE (`CVCWECSV`) | held by |
|---|---|---|
| input not validated before use | 20 (`:12`) | construction: the parse is the one way from `Bytes` to a commitment once `N54` keeps the constructors; the length is judged before the value exists; check 5 |
| syntactically invalid input accepted | 1286 (`:874`), 228 (`:197`) | construction: every 64 B string is a commitment and every other length is `none` |
| fields inconsistent with each other | 1288 (`:876`), 240 (`:209`) | construction: one field. Name against commitment is `first-sight`'s, value against commitment `commit-check`'s |
| validated before canonicalized | 180 (`:156`) | construction: one encoding, the 64 bytes as squeezed; no canonical step exists |
| deserialized into arbitrary objects | 502 (`:432`), 1287 (`:875`) | construction: no byte selects a type; the regime is the caller's static type |
| recursion, amplification, entity expansion | 674 (`:575`), 409 (`:354`), 776 (`:628`) | construction: the field holds neither nesting nor references, and expands to nothing |
| read past the input | 125 (`:108`), 126 (`:109`), 805 (`:653`) | construction by order: length equality before any read; check 5 at 0, 63 and 65 |
| a length field inconsistent with the data, overflow summing lengths, allocation from a length | 130 (`:113`), 190 (`:165`), 789 (`:641`), 770 (`:622`) | construction: the field carries no length; the record's lengths are `K42`'s frame |
| a quantity or index read from the input | 1284 (`:872`), 1285 (`:873`) | construction: none read |
| wrong byte order | 198 (`:173`) | gate: check 1 through `E206`'s check 6 at `g-commit`, the bytes in FIPS 202's order |
| trailing data accepted | 349 (`:307`) | construction: equality; 65 B is `none` |
| two readers disagree | 436 (`:376`), 115 (`:98`) | construction: one parse and one reader per regime; check 9 |
| authenticity not verified | 345 (`:303`), 347 (`:305`) | limit, by design: a parsed commitment carries no provenance (`:173-176`). The record's signature authenticates it (`K42`, `K8`, `K9`) and only `commit-check` binds it to a value; a function needing that binding takes `Matched` |
| read at a weaker form than written | 757 (`:610`) | construction today: no form byte. `K28`'s `CommitAlg`, once written here, is a one-arm sum and refuses any other tag |
| a replayed record | 294 (`:254`) | construction: `first-sight` returns `seen` and appends nothing; freshness is `K42`'s |
| decode cost driven by the sender | 400 (`:345`) | construction: 64 B fixed. `commit-check` is linear in the value, whose size the record states and `E217`'s size bound holds |
| a value read as another kind | 843 (`:678`) | type: a seam name, a keyed name, or the other regime's commitment at a commitment's place fails to load; checks 3 and 10 | ⚑ *as values; one regime's bytes re-parsed in the other is the grade carrier's, a named limit (§8.3)*
| a branch timed to reveal content | 208 (`:182`) | construction in source, §7.6; limit below source for the in-domain case, `K54` |
| a malformed field crashing the reader | 617 (`:529`), 248 (`:216`) | construction: the parse is total, `none` or `some` |
| padding from uncleared memory; padding or a field as a storage channel | 212 (`:186`), 226 (`:196`), 515 (`:441`) | construction: no padding. The 64 bytes are a function of the value, so a channel in them is a channel in the value, the publisher's |
| a size claimed by one party drawing a fetch from another | 406 (`:351`), 405 (`:350`) | outside the field: the value's size is the record's claim, `E217`'s bound and `K42`'s reader |

No class is new to the position.

### 7.8 The mint packet, restated

- **Elements:** one, as `:297-298`. The in-domain twins constrain the seam
  forms through one verdict body and one streamed state.
- **Band:** `UNASSIGNED`, as `:299-300`.
- **Catalog row:**
  ⚑ *DESIGN audit 2026-11-23: the row is §6's at `:302`, which the mint reads; it is stated once, there (§8.5).*
- **Ledger row:**
  ⚑ *DESIGN audit 2026-11-23: the row is §6's at `:304` (§8.5).*
- **The gate,** native on `E208`'s floor as `:305-308`. Checks 2, 3 and 8 stand
  as written. Restated and new:
  1. `commit-of m` equals `digest g-commit m` from the sponge's product
     surface for every `KATSHAKE256` message. That `digest g-commit m` is
     SHAKE256 over `00 02 02 00 || m` is `E206`'s check 6 at the `g-commit` arm
     (`docs/elements/specs/E206-keccak-sponge-SPEC.md:368`), read by name, as
     `E217` reads it at `g-seam-name`
     (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:219-222`);
     this fixture cannot reach the core's unlabelled root
     (`docs/elements/specs/E206-keccak-sponge-SPEC.md:272-277`). Mutant:
     `g-seam-name` in place of `g-commit`. The label-omitted mutant has no
     spelling on the product surface, since `initialize` always absorbs a label
     (`docs/elements/specs/E206-keccak-sponge-SPEC.md:416-417`); `E206`'s check 6
     carries it.
  4. As `:317-319`, run for both regimes. Mutants: a compare of the first 24
     bytes; of the first 63.
  5. `commit-parse` and `dom-commit-parse` return `none` at 0, 63 and 65 B and
     `some` at 64, and the reader returns the same 64 bytes. Mutant: the
     length check dropped.
  6. As `:322-323`, over the streamed state, ending in `commit-end` and in
     `dom-commit-end`; option N's clause is struck.
  7. As `:325-328`, for `first-sight` and for `dom-first-sight`. ⚑ *DESIGN audit (§8.2): a fifth case, a held commitment under a second name at another `chunk`, gives `recorded`. Mutant: the commitment direction compared without `chunk`, which the fifth case convicts*
  9. **New, the builders:** a signature walk over the module's extent finds
     exactly three defs whose result holds `Commit` (`commit-of`,
     `commit-end`, `commit-parse` through its option), the three twins for
     `(DomCommit i)`, and `commit-check` and `dom-commit-check` alone whose
     result holds a match witness. Mutant: a fourth def from `Bytes` to
     `Commit`.
  10. **New, the regimes:** a `(DomCommit i)` handed where `Commit` is
      required fails to load, and the reverse; each twin runs. Mutant: one
      type for both regimes, under which the negative rows compile.
- **Waits on:**
  - the order holding the crypto lane until the memopts track finishes
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:278-281`;
    `docs/elements/specs/E207-domain-separator-SPEC.md:119`);
  - `E206` steps 1, 3 and 2 built. Step 1 waits on `E205` steps 2 to 5,
    `E245`, `E250`, `E251`, `E248` step 4, `N53`, `N54`, `N91` with its
    design's distinguisher, and `E214` step 1
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:570-573`); steps 3 and 2
    on `records/author-calls.md:831` for `end`;
  - `E207` step 1 and `E212` step 1 built; `E208` is built;
  - `E217` built, for `SeamName` and `seam-name-bytes` in checks 3 and 7; ⚑ *and `E385` for the mark's `alg` and `chunk` in check 7; in a domain, `shrednet/SN32`'s keyed record for the same two fields (§8.2)*
  - `E244` step 3 built, for `(DuplexOut i x-name)` and `duplex-out-eq` in
    checks 7 and 10;
  - `enforcement/N54` for the kept constructors and `N53` (`E331`) for
    scope, the waits `E206` step 1 already carries;
  - `K35` §10's re-audit, for the width form of §7.4;
  - `K28` leaving `blocked`, for `CommitAlg` by a revisit with `K28` as its
    trigger.
  - `K42` is a consumer. No check here reads it, so the mint does not wait on
    it. No wait rests on `records/author-calls.md:825` under (a) or (b). ⚑ *`:825` is ruled (a), and no wait rests on it*
- **Size:** `lib/crypto/commit.chiral`, about 110 lines: §6's 70 and the
  in-domain twins, a record, two builders, a parse, a reader, a check, a
  first-sight entry, about 40. The judge, about 150 to 190 lines, and seven
  fixtures of about 20. One `run_phase` line. All `unmeasured`.

### 7.9 Prior art

A witness that records a pair on first sight and refuses a re-pairing is the
witnessed log of FD-72 surface 9 (`records/findings.md:2760`; RFC9162:2603,
AUTLOGW). Refusal by comparison on arrival is GitHub's documented rule for git,
reaching only a name the receiver holds (GHSHA1DC:157-158, FD-253). Full
collision resistance on content an in-group shares is Git's answer after a
practical collision (`docs/decisions/decision-domain-commitment.md` §3,
GITHASHTRANS through FD-52). A full-width compare without early exit on a
public digest: from memory, unpinned, no query run.

### 7.10 Owed outside this file

- `docs/arcs/crypto-primitives-arc.md:848`: "256-bit collision resistance" as
  §7.3's bound under its assumption; `req` widened to 2, 5, 7 and 9 (`:346`);
  the cell names the in-domain commitment under `records/author-calls.md:685`.
- `docs/arcs/parts/crypto-primitives-K42.md:78`: the exports of §7.4, the
  in-domain twins among them; a condition on `K42`: the in-domain record is
  sealed at rest and on the wire, and its log answers by keyed name.
- `docs/arcs/parts/crypto-primitives-K65.md:267`: `K50` reads `status: draft`.
- `docs/arcs/parts/crypto-primitives-K28.md:61`: `K50` reads `status: draft`.
- `docs/arcs/parts/crypto-primitives-K22.md:64` and `:181`: `:685` reads
  `dissolved`.
- A bank for the commitment and collision resistance, owed since `:347`.

## 8. DESIGN audit, 2026-11-23

Bundle: `python3 tools/pack/pack.py crypto-primitives/K50 --audit design`. The
whole design was read as it now stands, lines 1 to 355 with their ⚑ marks and
§7. **Verdict PASS, nine fixes**, each made on its own line with a ⚑ mark.
`status: audited`. The session runs the mint.

| # | fix | lines |
|---|---|---|
| 1 | §7.3's wording reduced to `records/author-calls.md:825` option (a), and the ruling's two rows placed | 422 to 434 |
| 2 | `:825` read `unreviewed` and option (c) as live | 383, 389, 644 |
| 3 | the first-sight rule's commitment direction refused an honest second name of one content | 29, 236, 242, 615, 635, the catalog row |
| 4 | `seen` decided what the log stores for a second signer, which is `K42`'s | 235 |
| 5 | §6's two rows carried ⚑ text after the closing backtick, so the pattern at `tools/pack/pack.py:1386-1387` matched neither and the mint would have stopped; restated at 302 and 304, and §7.8 points at them | 301 to 304, 591, 593 |
| 6 | the ledger row's dependencies lacked `E385`, which fix 3 reads | 304 |
| 7 | "a key every member holds buys no collision resistance" overstated the keyed function's loss | 491 |
| 8 | §7.5 held the grade "by placement"; probe 3 moved a domain commitment's bytes into a seam `Commit` | 510, 511, 577 |
| 9 | §7.2 used one arm for both regimes with no reason against the configuration rule | 403 |

### 8.1 The claim

Every sentence about collisions was read against the three kinds
`records/author-calls.md:825` (a) names. After fixes 1, 2 and 7 each says one
of them, and none says "impossible" or "cannot" of a collision.

| kind | where it is stated |
|---|---|
| exists | §7.3's first table row; line 424; the catalog row at `:302` |
| about 2^256 under the random-permutation assumption | line 4's ⚑; §7.3's second row; line 426; §7.6's 2^(4t) at a truncated compare; the catalog row |
| refused within what the holder has seen | §5's table; lines 418 to 420; line 427; §7.3's third row |

The bound is stated as `records/findings.md:7002` (FD-253) states it. The
machine-checked theorem covers the sponge and the fixed-length SHA3 functions
and gives SHAKE no details (SHA3JASMIN:1181), in a model where the permutation
is truly random (SHA3JASMIN:1356-1358), and FIPS202:32 gives SHAKE256 a
collision strength of min(d/2, 256). §7.3's second row carries all three and
the catalog row names the assumption. The permutation's fact, that it never
maps two states to one, belongs to `E249` and is quoted at line 424 only to
keep it apart from the hash.

**The two rows the ruling adds.** The compare-on-insert law: this design
carries it at the witness log, where `first-sight` compares on arrival over a
name to its commitment. A log holds commitments and no content, so within it a
second content under a held name is refused exactly when its commitment
differs; a second content with the first's commitment is the bound's case. The
law over a store that holds content, where the ruling's "impossible" holds,
sits in the store, `shrednet/SN17`, as
`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:385` places it.
The census gate over closed sets: no entry here holds a closed set, since a
commitment is one per published value. A consumer that pins a closed set of
commitments, `crypto-primitives/K65`'s trusted binaries for instance, holds
that census. No arc row holds either of the ruling's rows yet (grep for
"compare-on-insert" and "census gate over closed" across `docs/arcs/`, 2026-11-23).

### 8.2 Refusal by construction, tested

Each case on paper, with the mechanism or the limit.

| case | outcome | held by |
|---|---|---|
| two contents under one commitment, one reader, either order | `commit-check` matches each content whose recompute equals the record's commitment. Two that both match are a collision. A content whose recompute differs is `mismatch` in either order | refusal by construction for a differing recompute; the bound for two that match. A reader that keeps the first content and compares on insert refuses the second by the store's law (`shrednet/SN17`) |
| the same, at two readers who never talk | each accepts what matches; both accept different contents only under a collision | the bound. Nothing compares across readers, the limit GHSHA1DC:158 states for a signer who sees one half |
| a name re-paired, (n, c1) then (n, c2) | any log holding the first refuses the second and keeps both signed records | by construction within the log. Two logs that each hold one half see nothing until compared, a split view caught by comparison (`records/findings.md:2760`, RFC9162:2603); k of n is `K42`'s |
| a commitment re-paired, (n1, c) then (n2, c) | at one `alg` and one `chunk` the second is refused: a record that lies, or two contents under one commitment | by construction within the log, and the bound for the second reading |
| the same at another `chunk` or `alg` | a name is a function of the content and of the mark's `alg` and `chunk` (`docs/arcs/crypto-primitives-arc.md:206`; a chunked value's root is `K6`'s, `docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:308`), so one content published whole and chunked, or under a migrated `alg`, carries two names and one commitment | §5's table refused it as written. Fix 3 compares the commitment direction within one `alg` and `chunk`, and check 7's fifth case pins it |
| a record replayed | `seen`, nothing new decided | construction; freshness is `K42`'s |
| a reader who holds the name and takes one parcel | the parcel is checked against the name alone (`records/author-calls.md:638`), and the commitment stays unread | **limit, by `:638`'s placement.** A publisher who has built two contents under one 24-byte seam name, at about 2^96 work under the same assumption (`:638`), signs one record (n, c1) and serves the second content's parcels to partial takers, who accept them. The commitment catches it only when a reader takes the value whole, where `commit-check` returns `mismatch`, or when the publisher signs (n, c2), which a log holding (n, c1) refuses |

The same-pair row: two publishers of one public value produce one name and one
commitment, so `first-sight` returns `seen` for the second. The pairing is
consistent; whether the log keeps the second signer's record is the log's
layout, `K42`'s (fix 4).

`first-sight` now reads the mark's `alg` and `chunk` beside its name: `E385`'s
`(Mark l)` fields at the seam
(`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:193-198`),
and in a domain `shrednet/SN32`'s keyed record, an open row. Its type and its
one verdict body are unchanged in shape.

### 8.3 The in-domain twin

**It leaks to whoever holds its bytes.** `(DomCommit i)` is SHAKE256 of
`g-commit` and the value with no key, so a holder tests a guess at the value by
hashing the guess, the attack `records/author-calls.md:692` keyed tree nodes
against. It also equals the seam commitment of the same value, so a holder
links the domain's value to any seam publication of it. A member gains nothing
from either: a member holds the domain key and tests a guess by keyed name
already. An outsider gains both if the record or the bytes leave the domain.

**The rulings decide the form.**

- `:692` (c) keys a tree node only at the levels whose sibling paths are seen
  outside the domain. An unkeyed digest inside a domain is the tree's own
  answer wherever nothing outside sees it.
- `:638` sizes the commitment at 2^256. The one keyed mode `:639` allows has a
  keyed capacity of 256, which bounds a generic collision near 2^128
  (`docs/translations/keccak-sponge.md:209-210`), and a keyed 24-round
  function is a third construction, which `:639` refuses.

So keying the commitment would spend collision strength `:638` sized, or a
construction `:639` refused, for a secrecy the seal already gives. Decided: the
in-domain commitment stays unkeyed and is never seen outside its domain. Two
things carry "never seen". `K42`'s seal on the in-domain record at rest and on
the wire, which fix 8 marks load-bearing. And the type, which holds values
only.

**Probes, 2026-11-23,** each a scratch program run with
`CHIRALITY_CONTAIN_MB=512 timeout 60 bin/chirality run`:

| probe | form | result |
|---|---|---|
| probe 1 | `(data DomCommit ((i Ix)) …)` handed to `need-commit : (=> Commit I64)` | `load: dom-commit checked against a different data type` |
| probe 2 | the twin: a `Commit` at the seam site, and `dom-len` generic in `(0 i Ix)` at `ix-a` | runs, exit 6 |
| probe 3 | a `(DomCommit ix-a)`'s bytes read out and rebuilt as `(commit …)` at the seam site | runs, exit 4 |

Probe 3 is the limit. Bytes from `dom-commit-bytes`, or from the opened record
before `dom-commit-parse`, become a `Commit` through `commit-parse` and reach
the seam's record. Only the grade carrier refuses that
(`docs/arcs/crypto-primitives-arc.md:1186-1189`; `crypto-primitives/K68` at
`docs/arcs/crypto-primitives-arc.md:1346`), and every opened seal's plaintext
carries the same limit. A restriction on the one reader would leave the opened
record's bytes open, and a partial answer is refused here. No author fork
remains here: the rulings settle the construction, and the limit has its row.

### 8.4 Width, compare, parse, label

- **Width.** `Commit` is the 64-byte carrier built by `commit-of`, `commit-end`
  and `commit-parse` (§7.4). A truncated compare is refused by check 4: its
  last case alters the commitment's final byte, which convicts the 24-byte
  mutant and the 63-byte mutant, and §7.6 states why 24 bytes would void
  `:638`'s separation.
- **Constant time.** The tree's rule is `crypto-primitives/K54`'s cell: until it
  lands, each site that compares or selects on a secret is a named limit
  (`docs/arcs/crypto-primitives-arc.md:1205`). A seam commitment is public, and
  `E217`'s seam compare exits early on that ground
  (`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md:78-82`). An
  in-domain commitment is a secret-graded digest: §7.6 claims the branch-free
  source form, as `E244`'s compare over two outputs
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:48`),
  and leaves the emitted code to `K54`. The `K54` cell owes `dom-commit-check`
  in its list of sites.
- **Parse.** §7.7's sweep answers Shard 4
  (`docs/banks/attack-position.md:326-354`, `:463-470`, `:560-569`). Short
  input: 0 and 63 B are `none`, with the length judged before any read. Long
  input and trailing bytes: 65 B is `none`, by equality. Two encodings: one, the
  64 bytes as squeezed. Check 5 runs all three lengths.
- **Label.** `docs/arcs/parts/crypto-primitives-K23.md:196` puts a parameter in
  the label when two of its values can run over one input under one
  construction and one key; its cases are the output length and the tag length,
  each an input to the construction that changes its output. The regime changes
  nothing computed: both regimes are one function of the value alone, which
  `:638` holds "once per published value", and no key enters. A value in both
  regimes is one value with one commitment. An arm of its own would be a second
  unkeyed function anyone computes, which hides nothing (§8.3) and separates
  nothing the type does not. So the regime rides in the type, the in-domain
  twin uses `g-commit`, and `E207` and `E212` owe nothing.

### 8.5 The mint packet

- **Band** `UNASSIGNED`, as the bundle's §6 requires. **One element**: the two
  regimes share one verdict body and one streamed state, and the split reason
  holds.
- **Every `E#` named is minted:** `E206`, `E207`, `E208`, `E212`, `E214`,
  `E217`, `E244`, `E249`, `E331`, `E385`. Rows named as rows: `K28`, `K35`,
  `K42`, `K54`, `K68`, `shrednet/SN17`, `SN32`, `enforcement/N53`, `N54`,
  `N91`.
- **The rows** at `:302` and `:304` are §7.8's with fixes 3 and 6, on lines
  the pattern reads (checked with that pattern on this file: two rows, 9 and 8
  cells, as `docs/elements/catalog.md:666` and `docs/elements/ledger.md:488`).
- **The build waits** as §7.8 lists them, with `E385` and `SN32` added (fix 3).
  The standing order holding the crypto lane until the memopts track finishes
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:278-281`) holds every step.
- **Before `N53`, `N54` and `N91`.** `E206` step 1 waits on all three
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:570-573`), so every entry
  that hashes waits: `commit-of`, the streamed entries, `commit-check` and
  `Matched`. The in-domain half waits on `E244` step 3, which imports the
  sponge. One part hashes nothing: `Commit`, `commit-parse`, `commit-bytes`,
  and `first-sight` over `E217`'s `SeamName` and `E385`'s mark fields, gated by
  checks 3, 5 and 7. By its dependencies it can land before `N53` and `N54`, and
  it needs `N91` at no point. In that window a name still fails to load at a
  commitment's place (2026-10-04's second probe; probe 1 above), and
  `first-sight`'s verdict holds over what it is handed. Any importer builds
  `commit` over bytes of any length (GAP-28; probe 3's root builds
  `dom-commit` directly), so the 64-byte width holds only for values from the
  parse, and no `Matched` exists, so no binding is claimed. Whether the SPEC
  cuts that part as its own step is the SPEC's.

### 8.6 Prior art

Compare on arrival reaching only a name the receiver holds: GHSHA1DC:157-158
through FD-253. A split view caught by comparison: FD-72 surface 9
(`records/findings.md:2760`). Full collision resistance on content an in-group
shares: Git's move after a practical collision, through
`docs/decisions/decision-domain-commitment.md` §3. The exposure rule for an
unkeyed digest inside a domain rests on the tree's ruling `:692` and on no
outside source. A full-width compare on a public digest stays unpinned, as
§7.9 says, and no query was run.

### 8.7 Owed in other files

- `docs/arcs/crypto-primitives-arc.md:848`: the cell's claim worded as §7.3
  under `:825` (a), and the witness's commitment direction within one `alg`
  and `chunk`, beside §7.10's first item.
- `docs/arcs/crypto-primitives-arc.md:1205`: `K54`'s named sites gain
  `dom-commit-check`.
- `docs/arcs/crypto-primitives-arc.md:1346`: `K68`'s sinks gain the in-domain
  commitment's bytes and the opened in-domain record (§8.3).
- `docs/arcs/parts/crypto-primitives-K42.md:247` and `:260`: `first-sight`
  reads the mark's `alg` and `chunk`; the seal on the in-domain record at rest
  and on the wire is load-bearing; whether the log keeps a second signer's
  record of a pair it has seen.
- `docs/arcs/parts/crypto-primitives-K65.md:267` and
  `docs/arcs/parts/crypto-primitives-K28.md:61`: `K50` reads `status:
  audited`, which replaces §7.10's "draft".
- `records/author-calls.md:825`: its two rows need homes, the content store's
  compare-on-insert law (`shrednet/SN17`) and the census gate over closed sets.
- `records/crypto-primitives.md`: a row recording this audit.

Next step: `python3 tools/pack/pack.py crypto-primitives/K50 --mint`, run by the session.
