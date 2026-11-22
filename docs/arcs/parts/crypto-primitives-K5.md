---
row: crypto-primitives/K5
arc: crypto-primitives
title: the mark: the digest a content address is, at the length the author ruled, with the refusal for a target below its floor ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3.** A mark is a typed record of four fields and the digest is one of them: `alg`, a closed sum naming which digest; `digest`; `size`, read by the receiver before it accepts anything; and `chunk`, `whole` or `chunked n`, read by the asker's own router before it asks. This row was written as a digest at a length and the naming model makes it a record. `mark-of` is new work and E112's `block-id` at `lib/protocol/apc.chiral:48`, FNV-1a-64, is the precedent for the shape and too narrow to be the thing. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:638`.** The mark is the name, and collision is a separate carrier. Its `digest` is short and rides every reference: keyed and 16 bytes inside a domain, where no outsider computes a name, and 24 bytes at the stranger seam, where a publisher's collision on the name alone costs 2^96. `T9`'s 64 bytes (`.planning/CRYPTO-TRANSLATION.md:73-142`) leave this row for the commitment, `K50`, held once per published value, and a name never checks where a commitment is required.
kind: primitive
origin: new
req: 2; reads 6, 7, 8, 9
status: audited
updated: 2026-11-22
---

# crypto-primitives/K5: the mark: the digest a content address is, at the length the author ruled, with the refusal for a target below its floor ⚑ **AMENDED 2026-09-21 against `.planning/REACH-MODEL.md` §3.** A mark is a typed record of four fields and the digest is one of them: `alg`, a closed sum naming which digest; `digest`; `size`, read by the receiver before it accepts anything; and `chunk`, `whole` or `chunked n`, read by the asker's own router before it asks. This row was written as a digest at a length and the naming model makes it a record. `mark-of` is new work and E112's `block-id` at `lib/protocol/apc.chiral:48`, FNV-1a-64, is the precedent for the shape and too narrow to be the thing. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:638`.** The mark is the name, and collision is a separate carrier. Its `digest` is short and rides every reference: keyed and 16 bytes inside a domain, where no outsider computes a name, and 24 bytes at the stranger seam, where a publisher's collision on the name alone costs 2^96. `T9`'s 64 bytes (`.planning/CRYPTO-TRANSLATION.md:73-142`) leave this row for the commitment, `K50`, held once per published value, and a name never checks where a commitment is required.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a value has a mark, a typed record of `alg`, `digest`, `size`
  and `chunk`, whose digest is the value's name at the length
  `records/author-calls.md:638` rules: keyed and 16 B inside a domain, 24 B at
  the stranger seam. A keyed name and a seam name are two types, neither checks
  where the commitment is required, no name below its ruled length has a
  spelling, and no byte past `size` is accepted.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], "The permutation
  is a family parameterized only where the mathematics is, and a target below
  its floor fails to construct" (`docs/arcs/crypto-primitives-arc.md:102`), as
  amended there: each instance's constant is fixed in its module and no entry
  takes a length (`:106` onward). The roster puts the row on requirement 2
  alone (`docs/arcs/crypto-primitives-arc.md:206`). It also reads requirement 6,
  no user (`:142`), 7, its position and its wire bytes (`:145`), 8, the keyed
  name's index (`:162`), and 9, the four placements (`:1159`).
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none. No file under `docs/banks/` names a content address, a mark or
  `mark-of` (grep, 2026-10-04), and the bundle's bank census returns only
  banks that mention the word in other senses. The mark's shards sit in the
  reach model, in four designed rows of this arc and in one precedent in
  `lib/`, listed below. A bank for the mark is owed and this run's write
  surface does not hold it.

| what exists | where | rung | reached by |
|---|---|---|---|
| the four fields, and who reads each before the bytes arrive: `size` by the receiver before it accepts anything, `chunk` by the asker's router before it asks | `.planning/REACH-MODEL.md:62-72` | DESIGNED | `K5`, `K48` |
| `whole` commits to the bytes; `chunked n` to a tree root, one parcel proving it belongs to this value alone | `.planning/REACH-MODEL.md:74-77` | DESIGNED | `K6`, `K29` |
| `size` and `chunk` are separate so the parcel count is derived from both and carried by nothing | `.planning/REACH-MODEL.md:79-82` | DESIGNED | this row |
| a mark carries no location, party, time, transport or path | `.planning/REACH-MODEL.md:84-86` | DESIGNED | requirement 6 |
| the four fields are what an asker holds, and the wire form is separate (§10's envelope) | `.planning/REACH-MODEL.md:88-90` | DESIGNED | no row: goal condition 3 is unopened (bundle §6) |
| the name's lengths and the split from collision | `records/author-calls.md:638`, ruled, reading confirmed | ruled | `K5`, `K22`, `K27`, `K28`, `K50` |
| one keyed mode, the 12-round duplex, for tags; 24 rounds for the unkeyed commitment and derivation | `records/author-calls.md:639` | ruled | `K19`, `K4` |
| `g-seam-name`, tag `0x01`, `L = 192`, no fields; `enc(u) = T(u) \|\| left_encode(L(u)) \|\| F(u)` | `docs/arcs/parts/crypto-primitives-K23.md:153-161`, `:182` (`E207`, specced) | DESIGNED | `E206`, `K50`, this row |
| the configuration rule: a parameter rides in the label when two of its values run over one input under one construction and one key | `docs/arcs/parts/crypto-primitives-K23.md:196` | DESIGNED | every label |
| the derivation's context budget: label and context in 103 B, the context 98 B | `docs/arcs/parts/crypto-primitives-K23.md:169-175` | DESIGNED | `K4`, `K35` |
| the duplex's label placement, opening associated data or a key derived under a `DeriveUse` arm, left to `K19` | `docs/arcs/parts/crypto-primitives-K23.md:227-232` | DESIGNED | `K19` |
| `DuplexUse` holds `0x80` to `0x83`; the quarter runs to `0xBF` | `docs/arcs/parts/crypto-primitives-K23.md:155-157`, `:186-189` | DESIGNED | the new arm below |
| the site table: a keyed name inside a domain at 128 with no `E207` label; the seam name `g-seam-name` at 192 | `docs/arcs/parts/crypto-primitives-K27.md:149-150` (`E212`) | DESIGNED | this row |
| the keyed name's label DEFERRED to `K5`; its floor is the table value once `K5` adds the arm | `docs/arcs/parts/crypto-primitives-K27.md:247-248` | DESIGNED | this row |
| a truncated digest's collision resistance is half its length; the seam name's 2^96 is a collision on the name alone | `docs/arcs/parts/crypto-primitives-K27.md:74`, `:254`; SP800107:497-498 | published | this row, `K50` |
| the push: a name read from the same sponge as the commitment over the same content is the commitment's first 24 B, and the use label keeps them independent | `docs/translations/keccak-sponge.md:417-421` | DESIGNED | `E207`, this row |
| `Commit` and `SeamName` as two records; a `SeamName` where `Commit` is required fails to load | `docs/arcs/parts/crypto-primitives-K50.md:98-99` (P1, P2) | measured | `K50` |
| the seam name's type, read by `first-sight` and K50's check 3, DEFERRED to `K5` | `docs/arcs/parts/crypto-primitives-K50.md:276`, `:314` | DESIGNED | this row |
| a seam name and a commitment are each a function of one content, so a true pairing is one to one | `docs/arcs/parts/crypto-primitives-K50.md:238-241` | DESIGNED | `K50`'s witness rule |
| the commitment's computation, streamed or one-shot, waits on `:675` | `docs/arcs/parts/crypto-primitives-K50.md:200-208`; `records/author-calls.md:675`, unreviewed | open | `E206`, `K50`, this row ⚑ *Read `unreviewed`, `open` until 2026-11-22: `:675` was ruled 2026-10-06, the sponge waits for its linear record and no one-shot interim ships (§7).* |
| the key-and-context index: a brand per opened root, `kd` per derivation, the `DuplexUse` label as the domain term; `DigestUse` output takes no key position | `docs/arcs/parts/crypto-primitives-K36.md:167-174`, `:236` (`E214`) | DESIGNED | every keyed output |
| a keyed output leaves as bytes and comes back through a receive exit at a brand the receiving code names | `docs/arcs/parts/crypto-primitives-K36.md:238` | DESIGNED | this row's keyed name |
| a record field indexed by its own record's parameter lowers; a field naming a concrete data term does not load | `docs/arcs/parts/crypto-primitives-K36.md:91-96` (Q10, Q12); `records/lenses/gaps.md:397` | measured | this row |
| a generator's expansion stops at the mark's `size`, read before a byte is accepted, then is checked against the digest; "the name and its lookup" DEFERRED to `K5` | `docs/arcs/parts/crypto-primitives-K48.md:235-240`, `:341` | DESIGNED | `K48` |
| a refinement whose bound is an erased index: `pool-write`'s offset `(refine I64 (>= 0) (< n))` | `lib/memory/mem-linear.chiral:27` | IMPLEMENTED | `(Pool n)` callers |
| `block-id`: FNV-1a-64 over a section's encoding, 16 hex digits | `lib/protocol/apc.chiral:126-130`, `:141-147` | IMPLEMENTED, tested | `prog/scriba/samples/t6_apc_roundtrip.prog:88` |
| every constructor exported; names reach by blob order; a record with a quantity-1 field fails to register as linear | `records/lenses/gaps.md:383` (GAP-28); `records/lenses/problems.md:1574` (PRB-112), `:1588` (PRB-113) | measured, open | every witness here ⚑ *Read as three open holes until 2026-11-22: PRB-113 is FIXED, its carrier `E242` built; PRB-112 is homed at `enforcement/N53` (`E331`) and GAP-28 at `enforcement/N54`, unminted (`docs/arcs/parts/crypto-primitives-K4.md:348`).* |
| a strict site naming a concrete index does not lower | `records/lenses/gaps.md:397` (GAP-29); `lib/lowering/upper/lower.chiral:45-49` | measured, open | Shape B below |
| `E206`'s SPEC is blocked on PRB-113 and GAP-28 | `docs/elements/specs/E206-keccak-sponge-SPEC.md:16`, `:99` | blocked | the seam name's sponge ⚑ *Read "blocked on PRB-113 and GAP-28" until 2026-11-22: `E206` builds after `E205`, `E245`, `E251`, `E207`, `E212`, `E242` (built), `enforcement/N53` (`E331`) and `enforcement/N54` (`docs/arcs/parts/crypto-primitives-K4.md:348`).* |

`block-id` is the precedent for the shape and nothing more: 64 bits at no
collision resistance, a terminal protocol's block identity, called by one
sample. Nothing in `lib/` or `prog/` holds `mark-of` or a mark type (grep,
2026-10-04).

One drift to report. `.planning/REACH-MODEL.md:84` lists "no name" among what a
mark does not carry. That line predates `:638`, where "name" is the digest
itself, and it reads as a human-chosen name. The reach model is outside this
run's write surface.

### Probes, 2026-10-04

Eleven scratch programs in the scratchpad, compiled and run with
`bin/chirality run`, then deleted. The common head declared
`(data KeyIx () (kr))`, two one-arm `alg` sums, `(data Chunk () (whole) (chunked (n I64)))`,
`(data SeamName () (seam-name (sb Bytes)))`, `(data KName ((i KeyIx)) (kname (kb Bytes)))`,
`SMark` over a `SeamName` and `(DMark i)` over a `(KName i)`, and K36's
root callback at `kr`. P7 to P9 typed `size` as `(refine I64 (>= 0))` and
`chunked`'s field as `(refine I64 (>= 1))`.

| # | form | result |
|---|---|---|
| P1 | a seam mark built and its `size` read | lowers and runs, exit 7 |
| P2 | `(DMark i)` built and read by defs generic in `i`, inside the root callback | lowers and runs, exit 5 |
| P3 | a site taking `SeamName` handed a `(KName i)` | `load: type mismatch` |
| P4 | a record field naming `(DMark kr)` | `load: data-group: unknown name kr` |
| P5 | `fits : (=> (w n I64) (refine I64 (>= 0) (< n)) I64)`, called at a runtime size under guards `k >= 0` and `k < size` | lowers and runs, exit 4 |
| P6 | P5 with the guards removed, `k = 40` against size 10 | `load: cannot prove refinement` |
| P7 | P5's guard against `size` read out of a mark's refined field | lowers and runs, exit 6 |
| P8 | a mark built with `chunked 0` | `load: cannot prove refinement` |
| P9 | a def building a mark from an unguarded `I64` size | `load: cannot prove refinement` |
| P10 | an end offset `(refine I64 (>= 0) (<= n))`, a parameter, guarded `e >= 0` and `not (n < e)` | lowers and runs, exit 10 |
| P11 | P10 with the end written `(+ off len)` under the same guards | `load: cannot prove refinement` |

So a keyed name and a seam name are kept apart by two record types today (P3),
a mark indexed by its own brand lowers (P2) and one naming a concrete brand
does not load (P4, GAP-29). The size bound holds at each write as a
refinement over a runtime size, including one read from the mark (P5, P7,
P10), and an unguarded write past it has no spelling (P6). The guard leaves a
compound offset unproved (P11): the end is bound to a variable before its guard, a parameter or a `let` (both rerun at audit, exit 10), since path-sensitivity holds over a bare variable alone (`docs/definitions/status-ledger.md:208`). A zero
parcel size and an unchecked size fail at load (P8, P9).

## 3. The delta

1. **No keyed name label.** `E207` holds `g-seam-name` and no arm for the
   16 B keyed name (`docs/arcs/parts/crypto-primitives-K27.md:149`, `:247`).
2. **No types.** No record holds a seam name, a keyed name or a mark, and
   `K50`'s witness rule and negative compile row read a seam-name type that does
   not exist (`docs/arcs/parts/crypto-primitives-K50.md:276`).
3. **No `mark-of` and no check.** Nothing computes a name, and nothing turns a
   mark and received bytes into a verdict.
4. **No acceptance bound.** `K48` stops a generator at `size`
   (`docs/arcs/parts/crypto-primitives-K48.md:237-238`) and nothing states the
   mechanism that stops it.
5. **No floor refusal.** Nothing refuses a name at a length other than its
   ruled one.
6. **No boundary with the tree.** `chunked n`'s digest is `K6`'s root, and what
   `K6` owes the mark is unstated.

**Verdict:** a delta.

## 4. The shapes

Three questions. The first takes shapes; the tree settles the other two.

### The carrier

#### Shape A: two name records, a mark record per regime

- **Form:** `SeamName` over 24 B, unkeyed, no index. `(KName i)` over 16 B,
  indexed by `E214`'s key term, with its label `x-name` fixed inside the
  module. `SeamMark` holds `(alg SeamAlg)`, `(name SeamName)`, `size` and
  `chunk`; `(DomMark i)` holds `(alg DomAlg)`, `(name (KName i))`, `size` and
  `chunk`. Each `alg` sum carries one arm today. ⚑ *RESCOPED 2026-11-22 against `shrednet/SN39` (§7): `SeamMark`, `(DomMark i)`, `SeamAlg`, `DomAlg` and `Chunk` leave for shrednet's `(Mark l)` (`E385`) and `SN32`'s keyed record, and `(KName i)` gives way to `E244`'s `name` at `x-name`. Shape A holds for what stays: `SeamName` beside the keyed name and beside `Commit`.*
- **Costs:** the keyed name's label is fixed by its type and carried by no
  index, so `E214`'s check reads a type with one label as carrying it, the
  same reading `K50` takes for `Commit` (`docs/arcs/parts/crypto-primitives-K50.md:215-222`).
  Two `alg` sums where `K28` might later want one. A `(DomMark i)` kept past
  its root's scope leaves as bytes (`docs/arcs/parts/crypto-primitives-K36.md:174-175`).
- **Forbids:** a keyed name where a seam name is required, at load (P3); a
  seam mark naming the keyed construction in `alg`, since its sum holds no such
  arm; a keyed name under one root used under another, through `E214`'s brand guarantee (`docs/arcs/parts/crypto-primitives-K36.md:239`).
  It builds today (P1, P2).

#### Shape B: one label-indexed name, as `K27` chose for tags

- **Form:** the seam name `(Digest g-seam-name)` and the keyed name
  `(Ct i x-name)`, each reading its length from its label
  (`docs/arcs/parts/crypto-primitives-K27.md:234-241`).
- **Costs:** every strict site fails to lower or to load (GAP-29;
  `docs/arcs/parts/crypto-primitives-K50.md:100-103`, P3 and P6), so neither
  `K50`'s publication record nor a mark can hold a name as a field until a
  lowering row nobody has rostered lands (`docs/arcs/parts/crypto-primitives-K27.md:251`).
- **Forbids:** what Shape A forbids, and a name whose length and label drift.
  That second forbid cannot arise here: one label reaches each name type, named
  inside the module.

#### Shape C: one mark type with the regime in `alg`

- **Form:** one record, `digest` as bytes, `alg` naming keyed or seam at run
  time.
- **Costs:** a keyed name and a seam name are one type, so P3's refusal is
  lost; and requirement 8 asks every keyed output to carry its key term
  (`docs/arcs/crypto-primitives-arc.md:162`), which an unkeyed seam name cannot
  carry, so one type cannot meet it. `K28`'s cell already reads the two names as
  "each its own type" (`docs/arcs/crypto-primitives-arc.md:229`).
- **Forbids:** nothing either shape above does not.

### The keyed name's construction: the tree settles it

A keyed name is a pseudorandom function of the content under the domain key.
`:639` gives the stack one keyed mode, the 12-round duplex, carrying "sealing,
tags, keystream and key wraps", and a second keyed construction is ruled out
there. The 24-round keyed path is derivation, whose input is the label, a
32 B key and at most 98 B of context (`docs/arcs/parts/crypto-primitives-K23.md:169-175`),
so a value of any length has no place in it. The keyed name is the duplex's
output under a new `DuplexUse` arm, `x-name`, `T = 0x84`, `L = 128`, no
fields. It takes its own arm because a name and a tag can run over one input under
one construction and one key, which is the configuration rule's case
(`docs/arcs/parts/crypto-primitives-K23.md:196`): under `x-tag t128`, a tag taken over the value alone, under the domain key and the name's nonce, would equal the
name, and either would pass as the other. The equality needs that one key and that one nonce, and wherever both coincide the label is all that separates the two. Its label rides
wherever `K19` places every duplex label (`docs/arcs/parts/crypto-primitives-K23.md:227-232`). A name is a function of its content, so its call runs under one fixed nonce per domain key; that repeated key and nonce is `K30`'s to price, the nonce discipline (`docs/arcs/crypto-primitives-arc.md:231`), before the keyed half gates.

The seam name is `E206`'s sponge, SHAKE256 of `enc(g-seam-name) || m` read to
24 B, where `enc(g-seam-name)` is `01 01 C0`
(`docs/elements/specs/E207-domain-separator-SPEC.md:56`). Requirement 1 is met
by the translations these two sit on: the sponge's at
`docs/translations/keccak-sponge.md:417-421`, and the duplex's under `K3`.

### What the name covers, and `size`: the tree settles it

A `whole` name covers the bytes alone (`.planning/REACH-MODEL.md:76`), and its input is pinned at `enc(g-seam-name) || m` (`docs/arcs/parts/crypto-primitives-K23.md:182`), which gate check 1 tests.
Absorbing `size` would add no binding: `enc(u) || m` already determines `m` and its length with it
(`docs/arcs/parts/crypto-primitives-K23.md:164-166`), so the name is a function of one content either way, as `K50`'s first-sight rule needs
(`docs/arcs/parts/crypto-primitives-K50.md:238-239`), and a mark stating a false `size` is refused by the check's exact count below.
So `size` stays outside the digest, and acceptance holds it:

- **Each write is bounded.** Bytes enter an accepted value through one entry
  whose end offset is `(refine I64 (>= 0) (<= size))`, `size` read from the
  mark (P7, P10). A write past it has no spelling (P6). A generator stops at `size` the same way only where it emits through this entry and holds no output of its own: a total generator that returns one `Bytes` builds every byte before a write is guarded, so emitting through the entry is a condition on `K48`'s generators (`docs/arcs/parts/crypto-primitives-K48.md:234-238`), which that design states as a stop and gives no mechanism for.
  The bound sits on every write and carries no counter, so a sink used
  twice can overwrite and cannot exceed `size`: PRB-113 does not reach it.
- **The end is exact.** The check returns a closed sum: `held` with a witness
  when the bytes received equal `size` and the digest matches; `short` when the
  source ends early; `over` as the false branch of the write's guard; and
  `mismatch`. A stated size above the true one ends `short`, and one below it
  ends `over` or `mismatch`.
- **`chunked n` asks one thing of `K6`.** A parcel proves membership one at a
  time (`.planning/REACH-MODEL.md:77`), so a stated `size` below the true one
  could end a fetch early with every parcel checked. `K6`'s root binds the
  parcel count, directly or through the tree's shape, so a mark whose `size`
  disagrees with its root holds no complete value. `n` is the parcel size in
  bytes, at least 1 (P8), and the count is `ceil(size / n)`
  (`.planning/REACH-MODEL.md:81-82`). Fanout, the root function, its labels
  and the node width are `K6`'s; the root is read at the regime's name length, since a parcel check handles the name alone (`:638`).

**The floor.** No entry takes a length. `seam-name-of` and `kname-of` name
their label inside the module, as `commit-of` does
(`docs/arcs/parts/crypto-primitives-K50.md:164-167`), and each parse reads
exactly its arm's bytes, 24 or 16, and refuses every other length. A shorter
name has no constructor that produces it, and its floor is the site table's
value (`docs/arcs/parts/crypto-primitives-K27.md:248`).

## 5. The call

- **Chosen: Shape A.** It builds today (P1, P2) and holds both refusals the row
  needs, a keyed name where a seam name is required (P3) and, through `K50`'s
  `Commit`, a name where a commitment is required
  (`docs/arcs/parts/crypto-primitives-K50.md:99`). Shape B's added forbid
  cannot arise, since one label reaches each name type from inside the module,
  and it would leave the mark and the publication record unable to hold a name
  (GAP-29). Shape C fails requirement 8. This matches `K50`'s call for the same
  reasons (`docs/arcs/parts/crypto-primitives-K50.md:215-222`). ⚑ *Since 2026-11-22 (§7): the mark records left with `shrednet/SN39`, so the GAP-29 ground against Shape B no longer reaches this row's keyed name, and the keyed name is `E244`'s output under `x-name`, label-indexed as `K36` Q2 indexes every duplex output. The call holds for the seam name.*

### Requirement 9's four placements

| placement | the seam name and `SeamMark` | the keyed name and `(DomMark i)` |
|---|---|---|
| type indices | none; the label fixed inside the module; `size` refined `>= 0`, `n` refined `>= 1`; each accepted write's end refined `<= size` | `E214`'s key term `i`; the label `x-name` fixed inside the module; `size` and `chunk` as at left |
| grades in and out | the content's grade in; the name's out grade is the content's grade, and no declassification is claimed here | as at left; a keyed name over a secret value is equality under the domain key, and whether that declassifies is `K54`'s, behind `CW18` and `GS2` (`docs/arcs/crypto-primitives-arc.md:1205`) |
| witness | `held`'s witness, made by the check alone; forgeable until GAP-28 and PRB-112 close ⚑ *read: until `enforcement/N54` and `N53` (`E331`) land, 2026-11-22* | the same, indexed by `i` ⚑ *the keyed column leaves this row (§7)* |
| effects | none: `seam-name-of`, the parse and the check are total and pure over bytes handed in | none |

**Requirement 7.** The name is computed per message creation and checked per
parcel, symmetric in both, with no public-key call. On the wire a reference
carries the name alone, 24 B or 16 B (`:638`), and `K33` holds the declaration.
**Requirement 6.** A mark holds no party (`.planning/REACH-MODEL.md:84-86`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The carrier | RESOLVED | Shape A; requirement 8 (`docs/arcs/crypto-primitives-arc.md:162`), `K28`'s cell (`:229`), P1 to P4 ⚑ *2026-11-22: the records go to shrednet and the keyed name to `E244` (§7, items 1 and 2)* |
| 2 | The keyed name's label | RESOLVED | `x-name`, `T = 0x84`, `L = 128`, no fields, in `DuplexUse`; `:639`, the derivation budget (`docs/arcs/parts/crypto-primitives-K23.md:169-175`), the configuration rule (`:196`). Entering it in `E207` is a `revisit` of `E207`, which `docs/arcs/parts/crypto-primitives-K27.md:290` already names |
| 3 | The seam name's type, read by `K50` | RESOLVED | `SeamName`, 24 B, unkeyed, made by `seam-name-of` or by a parse of exactly 24 B |
| 4 | The keyed name's placement in the duplex, and its fixed nonce | DEFERRED(`K19`, `K30`) | `docs/arcs/parts/crypto-primitives-K23.md:227-232`; a name is a function of its content, so it runs under one nonce per domain key, which the nonce discipline prices (`docs/arcs/crypto-primitives-arc.md:231`) ⚑ *Read DEFERRED until 2026-11-22: RESOLVED by `K19` Q6 to Q8 (`docs/arcs/parts/crypto-primitives-K19.md:250-252`), built as `E244` step 3's `name`, which owns the keyed name (§7, item 2)* |
| 5 | Which key names a domain's values | DEFERRED(`E216`, `key-custody/KC17`) | the key is reached through `E214`'s brand; its place in the hierarchy is `E216`'s, its opening `KC17`'s (`docs/arcs/parts/crypto-primitives-K36.md:242`) |
| 6 | Streamed or one-shot name computation | DEFERRED(`records/author-calls.md:675`) | the same fork `K50` carries (`docs/arcs/parts/crypto-primitives-K50.md:200-208`); a value larger than the 4 KB floor streams only under option L ⚑ *Read DEFERRED until 2026-11-22: RESOLVED by `:675`, ruled 2026-10-06. `seam-name-of` is `E206`'s `digest` at `g-seam-name` (`docs/elements/specs/E206-keccak-sponge-SPEC.md:152-160`); a streamed name is the same entries over `E206`'s linear state, which `E206` owns* |
| 7 | Whether `size` is absorbed into the name | RESOLVED | outside the digest; the bytes alone (`.planning/REACH-MODEL.md:76`) at `E207`'s pinned input (`docs/arcs/parts/crypto-primitives-K23.md:182`); absorbing it adds no binding (`:164-166`), and the check's exact count refuses a false `size` (§4) |
| 8 | How `K48`'s bound is enforced | RESOLVED | the write's end refined `<= size` (P6, P7, P10); a condition on `K48`: each generator emits through that entry and holds no output of its own (§4) |
| 9 | The tree root's obligations to the mark | DEFERRED(`K6`) | the root binds the parcel count; fanout, chunk size, labels and node width are `K6`'s (`docs/arcs/crypto-primitives-arc.md:207`) |
| 10 | Which name a sealed value on the open infrastructure carries | DEFERRED(`K22`) | waits on `R24` (`docs/arcs/crypto-primitives-arc.md:223`; `.planning/REACH-MODEL.md:774`) |
| 11 | Whether a domain-named value also carries a commitment | DEFERRED(`records/author-calls.md:685`) | it changes `K50` and the publication record and leaves the mark unchanged, since the mark never carries the commitment (`:638`) |
| 12 | `alg`'s migration: what a second arm costs, what a build lacking an arm does | DEFERRED(`K28`) | `docs/arcs/crypto-primitives-arc.md:229`; this row holds one arm per regime ⚑ *2026-11-22: no `alg` sum stays here; the seam arm is `(MarkAlg l)`'s secure arm at `shrednet/SN32` (§7)* |
| 13 | "The name and its lookup", from `K48` | RESOLVED in part | the name's equality over its bytes is this row's, and a name is public within its regime, so the comparison needs no constant-time form. The store that maps a name to a held value has no row, since goal condition 3 is unopened |
| 14 | The mark's own wire form | no row | `.planning/REACH-MODEL.md:88-90` puts it in §10's envelope; goal condition 3 holds no arc. A reference carries the name alone (`:638`), so nothing here waits on it |
| 15 | A forged witness, scope by blob order | limit, GAP-28, PRB-112 | the witness holds for values made through the check; owners as `docs/arcs/parts/crypto-primitives-K36.md:240` states ⚑ *2026-11-22: the owners are `enforcement/N54` (GAP-28) and `enforcement/N53`, `E331` (PRB-112)* |

No NEEDS-AUTHOR question opens here.

## 6. The mint packet

- **Elements:** one. The two name types, the two mark records, the acceptance
  bound and the floor constrain each other: `size` and `chunk` are shared, the
  check returns one verdict sum, and the floor refusal is one rule over both
  parses. The keyed half builds after `K19`; the SPEC stages it. ⚑ *Re-spelled 2026-11-22 (§7, item 5): the element is the seam name, its parse, the write bound and the check; the catalog and ledger rows below are the minted text and §7 gives their replacements.*
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The mark: a value's name at the ruled length, typed by regime, and a size no accepted byte passes.** A seam name is SHAKE256 of the g-seam-name label and the value, read to 24 bytes; a keyed name is the 12-round duplex's output under the new x-name label at 16 bytes, indexed by E214's key term. SeamName and KName are two records, and a mark is SeamMark or DomMark i, each holding alg, the name, size and chunk; a keyed name where a seam name is required fails to load, and neither checks where a commitment is required. No entry takes a length and each parse refuses every length but its own. Every accepted write's end is refined at or below the mark's size, so a write past it has no spelling and a generator emitting through it stops at size, and the check returns held, short, over or mismatch. chunked n's digest is K6's root. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2; Motorist (KEYAKV2); SP 800-107 §5.1; E112's block-id as the shape's precedent | SH |`
- **Ledger row:**
  `| E<NN> | mark | design | the mark: SeamName and KName i, SeamMark and DomMark i, seam-name-of over g-seam-name and kname-of over x-name, parses at exactly 24 and 16 bytes, the write bound at size and the check to held, short, over or mismatch | E206, E207, E212, E214, E208 | SH |`
- **The gate,** one native judge on `E208`'s floor (`records/author-calls.md:546`),
  each check with the mutant it convicts:
  1. `seam-name-of m` equals `E206`'s unlabelled SHAKE256 over `01 01 C0 || m`
     read to 24 B, as `K23`'s rows check their labels
     (`docs/arcs/parts/crypto-primitives-K23.md:308-309`). Mutant: the label's
     length at 512, `02 02 00`.
  2. over one `m`, the seam name is no prefix of `commit-of m`. Mutant:
     `g-commit`'s label in `seam-name-of`.
  3. the seam parse refuses 16, 23 and 25 B and accepts 24; the keyed parse
     refuses 15, 17 and 24 B and accepts 16. Mutant: a parse that reads any
     length.
  4. negative compile: a `KName` handed where `SeamName` is required fails to
     load, its twin compiles (P3). Mutant: one name record for both.
  5. negative compile: an unguarded write past `size` fails to load, its
     guarded twin compiles (P6, P7, P10). Mutant: the write's end typed as a
     plain `I64`.
  6. negative compile: `chunked 0` and a mark built from an unchecked size fail
     to load (P8, P9). Mutant: `n` typed as a plain `I64`.
  7. the check over `size` plus one, `size` minus one, one flipped byte and the
     exact value returns `over`, `short`, `mismatch` and `held`. Mutant: the
     exact-count test dropped, so `short` reads `held`.
  8. under one key, one nonce and one value, `kname-of` differs from the first 16 B of
     `x-tag t128`'s output. Mutant: `x-name` aliased to `x-tag t128`.
- **Waits on:** `E206` built, itself blocked on PRB-113 and GAP-28
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:16`), and `:675` for
  streaming; a `revisit` of `E207` adding `x-name`; `K19` and `K30` for `kname-of` and check 8;
  `E214` for check 3's keyed half, and with the closure of GAP-28 and PRB-112 for the witness and
  the brand; `K6` for a `chunked` mark's digest; and `E208`, at `design` (`docs/elements/ledger.md:479`), whose judge floor the native gate runs on (`records/author-calls.md:546`). ⚑ *Read until 2026-11-22; the waits as they stand are §7, item 3.*
- **Size:** M. A module `lib/crypto/mark.chiral` of about 150 lines and a gate
  of about 200, on `K50`'s packet as the measure
  (`docs/arcs/parts/crypto-primitives-K50.md:301-306`), plus one phase line;
  `unmeasured`.
- **Rows this run would add, and did not:**
  - a `revisit` of `E207`: the arm `x-name`, `0x84`, 128;
  - a bank for the mark and the name;
  - the name-to-value store, `K48`'s lookup, which waits on goal condition 3;
  - the mark's wire form, `.planning/REACH-MODEL.md` §10, which waits on the same;
  - a correction to `.planning/REACH-MODEL.md:84`'s "no name".
- **Related:** [[arcs/crypto-primitives-arc]] rows `K6`, `K19`, `K22`, `K23`
  (`E207`), `K27` (`E212`), `K28`, `K29`, `K33`, `K36` (`E214`), `K48`, `K50`;
  `E206`, `E216`.

Every `E#` named here is minted.

## 7. Revisit against `shrednet/SN39`, 2026-11-22

**Trigger:** `shrednet/SN39` (`docs/arcs/shrednet-arc.md:207`, `closed`; DESIGN
audit PASS, `docs/arcs/parts/shrednet-SN39.md:361-363`), its §6 residue 1
(`:317-325`) and questions 2, 3, 5, 6 and 7 (`:276-281`). The `E217` SPEC
(`docs/elements/specs/E217-mark-values-name-at-ruled-SPEC.md`, `blocked`,
`c7c28681`) measured its reach as R1 (`:19-30`) and R2, `E244` step 3
(`:31-39`).

**Verdict: RESCOPE.** The row's boundary moved. Shape A holds for what stays.
No new row opens: the work that leaves lands in rows that exist, `shrednet/SN16`
(`E385`), `shrednet/SN32` and `crypto-primitives/K19` (`E244`).

### 1. What `E217` builds, and what it hands over

One owner per type. `crypto/mark` is `lib/crypto/mark.chiral`; the mark module
is `lib/protocol/shrednet/mark.chiral` (`E385`, `docs/elements/ledger.md:638`).

| type or def | owner now | home |
|---|---|---|
| `SeamName`, 24 B, unkeyed | `E217` | `crypto/mark` |
| `seam-name-of`, `E206`'s `digest` at `g-seam-name` | `E217` | `crypto/mark` |
| the seam parse at exactly 24 B, the byte reader, the plain compare (Q13) | `E217` | `crypto/mark` |
| the write bound, each accepted write's end refined `(>= 0) (<= size)`, `size` handed in as a refined `I64` (`shrednet-SN39.md:287`) | `E217` | `crypto/mark` |
| one verdict sum `held`, `short`, `over`, `mismatch` over a witness type, the seam witness and the seam check | `E217` | `crypto/mark` |
| the guarantee line, `nil` | `E217`, and it stays `nil`: no key enters `crypto/mark` | `crypto/mark` |
| `SeamMark` | handed over: `(Mark l)` | `E385`, the mark module |
| `SeamAlg` | handed over: `(MarkAlg l)`, `fnv1a-64` today; the seam arm replaces it at `SN32` (`shrednet-SN39.md:277`, `:280`) | `E385`, then `SN32` |
| `Chunk` | handed over: `(Chunking l)`, `ch-whole`; `chunked n` at `SN32` with `K6` | `E385`, then `SN32` |
| the mark-level maker and check | handed over: `mark-of` and `mark-check`, whose body calls `E217`'s seam check at `SN32` (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:494`) | `E385`, then `SN32` |
| the name field of the record | handed over: `(MarkDigest l)`, 24 B | `E385` |
| `(DomMark i)`, `DomAlg`, `K6`'s `(DomMark i b)` (`docs/arcs/parts/crypto-primitives-K6.md:566`) | handed over: the keyed record (`shrednet-SN39.md:280-281`) | `SN32` |
| the keyed check, its witness and the mark-level keyed check | handed over: built with the keyed record over `E244`'s `name` and `E217`'s write bound and verdict sum | `SN32` |
| `(KName i)`, `kname-of`, its two exits, its compare | handed over: `E244`'s `name` under `x-name` (item 2) | `crypto/keyak` |
| the index, `CryptoForm` | never here: `E341` (`docs/elements/ledger.md:594`) | `lib/protocol/shrednet/crypto-form.chiral` |

The keyed check goes with the keyed record because its witness is an indexed
type (first parameter of kind `KeyIx`), and `E214`'s census gives every extent
that declares one its own send and receive exit
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263`,
`:274-275`). In `crypto/mark` that is a second exit pair for a witness nobody
sends. With it at `SN32`, `crypto/mark` declares no indexed type and holds no
exit.

**What makes a `(Mark l)` value `secure`.** All four, and the insecure form has
none of them:

1. `alg` is the seam arm, SHAKE256 over `enc(g-seam-name) || m`;
2. the 24 B digest is made only by `seam-name-of` over the bytes, or by the seam
   parse at exactly 24 B from the wire;
3. `mark-check`'s `held` comes only through `E217`'s seam check, the exact count
   and the recomputed name;
4. the index is `secure`, which has no constructor until `enforcement/N54` and
   `SN44` (`docs/arcs/parts/shrednet-SN1.md:257`; `docs/arcs/shrednet-arc.md:212`).

The width and the parse at exactly 24 B are the same in both forms
(`shrednet-SN39.md:279`). A digest of FNV-1a-64's 8 B and 16 zero bytes is the
insecure form and never `secure`.

**The keyed regime** is no value of `(Mark l)` (`shrednet-SN39.md:280`). Two
constraints on `SN32`'s keyed record, for its design: a record field naming the
concrete label `x-name` does not load today (`K36` Q10,
`docs/arcs/parts/crypto-primitives-K36.md:94`; E217 SPEC `:95`; GAP-29, owner
`lowering-and-emit/LE34`), so the record is generic in its label index or waits
on `LE34`; and the census reads a type as indexed by its first parameter's kind
(`E214` SPEC `:263`) while every shrednet `data` carries `CryptoForm`
(`docs/arcs/parts/shrednet-SN1.md:260`), so the parameter order that keeps the
keyed record in the census is `SN32`'s to state.

### 2. The keyed name has one owner: `E244`

`E244` step 3's `name` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-182`)
is the keyed name's computation and its type. By the two designs' own rules:

- **The module that holds the key.** `records/author-calls.md:639` gives the
  stack one keyed mode, the duplex. `K19` Q7 and Q8
  (`docs/arcs/parts/crypto-primitives-K19.md:251-252`) fix `x-name`'s N and its
  tokenless entry in `crypto/keyak`. A `kname-of` in `crypto/mark` would forward
  a `(Key i)` to that entry and re-wrap its output, which `N54` forbids once
  `crypto/keyak` keeps its constructors (E217 SPEC `:37-39`), or carry it out
  through `crypto/keyak`'s send exit and back in through a receive exit of its
  own, the crossing `K36` keeps for bytes that leave (`:238`).
- **The index the name carries.** The use label is the second index on every
  duplex output (`K36` Q2, `docs/arcs/parts/crypto-primitives-K36.md:236`;
  `E214` SPEC `:36`), and `K19` Q17 gives every `E244` output `(… i u)`
  (`crypto-primitives-K19.md:261`). `(KName i)` carries its label by its type
  alone, a cost this design took (`:152-154`) on one ground: a mark record
  could not hold a name at a concrete label as a field (GAP-29, `:167-170`,
  `:248-249`). The records left with `SN39`, and the ground left with them.
- **The census.** One send and one receive exit per extent that declares an
  indexed output (`E214` SPEC `:274-275`). One keyed name type is one exit
  pair, `crypto/keyak`'s.

**Prior art.** FD-99 reads a deterministic keyed name as the keyed duplex's own
PRF use, the full-state keyed sponge under a reusable IV, analysed as a mode of
the keyed primitive (`records/findings.md:3695`); `K19` Q8 rests on it. A query
of `records/findings.md` for `convergent`, `keyed name` and `keyed content
address` matched no pin on where a content-addressed store with keyed names
puts the construction. Tahoe-LAFS's convergence secret is the nearest known
case, unpinned; research is owed and nothing here leans on it.

**What the `E217` SPEC must change.** Steps 3, 4 and 5 leave. `crypto/mark`
imports neither `crypto/keyix` nor `crypto/keyak`; its line stays `nil`; it
declares no indexed type and holds no exit, so `E214`'s C6 prints it `empty`
(`:97-98`). §1 (`:54-63`, `:77-78`) and §2's rows `:90`, `:91`, `:94-95`,
`:97` and `:99` follow, the blob names losing `KName`, `kname`, `kname-of`,
`whole` and `chunked`. The gate keeps rows 1, 2 (waiting on `K50`), 3a, 5 and
7; row 4 stays, re-spelled as `E244`'s `name` output where `SeamName` is
required failing to load beside a twin that compiles, and waits on `E244` step
3; rows 3b and 8 move to `E244`; row 6 leaves with `Chunk` and the record
(§4 `:248-249`, `:254-258`). R1, R2 and the follow-on (`:16-45`, `:108-110`,
`:283-292`) close, and the drift list (`:293-298`) is cured here.

**What the `E244` SPEC must add.** Its send exit and receive exit, which it
does not state (§1 `:29-45`, step 3 `:174-182`) and `E214`'s census requires;
the receive exit refusing every length but its label's, exactly 16 B at
`x-name`, with this design's check 3b and its mutant, a parse of any length.
The length is the label's (`E212`); a receive exit generic in an erased `u`
cannot read it, so the carrier, a witnessed label or an exit at the concrete
label, is the SPEC's to measure (this run's probe of the first did not answer
inside its time and was dropped). Check 8 and its mutant, `x-name` aliased to
`x-tag t128`, join step 3 beside row 6. A plain compare of two names at one key
term (Q13), for the keyed check `SN32` composes.

### 3. Stale cites, marked in place

- `records/author-calls.md:675` was ruled 2026-10-06 (§2 row, Q6).
- PRB-113 is FIXED (`E242`, built); PRB-112 is `enforcement/N53` (`E331`); GAP-28
  is `enforcement/N54` (§2 rows, the witness placement, Q15).
- The frontmatter read `draft` after the DESIGN audit passed at `d712765b`; it
  reads `audited`.
- **The waits as they stand:** `E206` steps 1 and 2 built, after `E205`, `E245`,
  `E251`, `E207`, `E212`, `E242` (built), `N53` (`E331`) and `N54`
  (`docs/arcs/parts/crypto-primitives-K4.md:348`); `E207` built, for
  `g-seam-name`; `E214` step 1, for `crypto/keyguar`; `E208`'s judge floor;
  `K50`'s `commit-of` for row 2; `E244` step 3 for row 4's keyed side; `N54` and
  `N53` for the witness. `K19`, `K30`, `E214`'s brand, `K6` and `:675` leave
  the list with the keyed half, `Chunk` and the ruling.

### 4. The collision carriers

- **The 24 B seam name:** untouched. `E217` keeps it, and `SN39` holds 24 B in
  both forms (`shrednet-SN39.md:279`), under `records/author-calls.md:638`.
- **The 16 B keyed name:** its length is untouched (`:638`); `E244` builds it at
  16 B under `x-name`. Its owner moves.
- **The 64 B commitment:** untouched. `K50`'s `commit-of` under `:670`, `:673`
  and `docs/decisions/decision-domain-commitment.md`; this row never carried
  it, and row 2 (the seam name is no prefix of `commit-of m`) stays here.
- **`records/author-calls.md:825`**, open and held for a later batch: nothing
  in this design depends on its answer. Its options add laws on stores and on
  closed sets and a bound under a named assumption; none changes a name's
  type, length, construction or check, and `E217` holds no store (Q13).
- `docs/decisions/decision-domain-commitment.md:211-212` names the in-domain
  commitment's index type as `(KName i)` beside `SeamName`; under item 2 it is
  `E244`'s `name` output at `x-name`, which `K50` Q9 reads.

### 5. The minted element changes

The catalog sentence (`docs/elements/catalog.md:666`) and the ledger row
(`docs/elements/ledger.md:488`) state the keyed name, `KName`, the two mark
records and `chunked n`'s root as this element's. The replacements:

`| E217 | **The mark's name: a value's seam name at the ruled 24 bytes, and a size no accepted byte passes.** A seam name is SHAKE256 of the g-seam-name label and the value, read to 24 bytes, held as SeamName and made only by seam-name-of or by a parse that refuses every length but 24; a keyed name where a seam name is required fails to load, and neither checks where a commitment is required. Every accepted write's end is refined at or below the stated size, so a write past it has no spelling and a generator emitting through it stops at size, and the check over a name, a size and the bytes returns held, short, over or mismatch. The mark record holding the name, alg, size and chunk is shrednet's (E385), and the seam name is its secure value at shrednet/SN32; the keyed name is E244's name under x-name. | primitive | OURS | Not built | SHAKE256, FIPS 202 §6.2; SP 800-107 §5.1; E112's block-id as the shape's precedent | SH |`

`| E217 | mark | design | the seam name: SeamName, seam-name-of over g-seam-name, the parse at exactly 24 bytes, the write bound at size, one verdict sum and the seam check to held, short, over or mismatch; the record is E385's, the keyed name E244's | E206, E207, E212, E214, E208, E244 | SH |`

The call, the placements' keyed column and §6's packet changed, so a DESIGN
re-audit is owed before the `E217` SPEC is amended. The roster cell
(`docs/arcs/crypto-primitives-arc.md:206`) and this file's title gain one line
together, `SN39` residue 3: *"⚑ RESCOPED 2026-11-22 against `shrednet/SN39`.
The record, its `alg` sums and `chunk` are shrednet's (`E385`, `SN32`); this
row is the seam name, its parse, the write bound and the check, and the keyed
name is `E244`'s."* The row stays `specced`, its SPEC `blocked` until the
re-audit and the SPEC's revisit land.
